#!/usr/bin/env python3
"""Reusable Docker build + smoke-test + cleanup script for Home Assistant add-ons."""

from __future__ import annotations

import argparse
import re
import socket
import ssl
import subprocess
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

import yaml

REPO_ROOT = Path(__file__).resolve().parent.parent


def run_cmd(cmd: list[str], cwd: Path | None = None, check: bool = False) -> subprocess.CompletedProcess[str]:
    return subprocess.run(cmd, cwd=cwd, text=True, capture_output=True, check=check)


def free_host_port() -> int:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        s.bind(("127.0.0.1", 0))
        return int(s.getsockname()[1])


def detect_endpoint(config_path: Path) -> tuple[str, int] | None:
    data = yaml.safe_load(config_path.read_text(encoding="utf-8")) or {}
    webui = str(data.get("webui") or "")
    scheme = "https" if webui.lower().startswith("https://") else "http"
    m = re.search(r"\[PORT:(\d+)\]", webui)
    if m:
        return scheme, int(m.group(1))
    ports = data.get("ports") or {}
    for key in ports:
        m = re.match(r"(\d+)", str(key))
        if m:
            return scheme, int(m.group(1))
    return None


def discover_addons() -> list[str]:
    addons: list[str] = []
    for cfg in sorted(REPO_ROOT.glob("*/config.yaml")):
        if (cfg.parent / "Dockerfile").is_file():
            addons.append(cfg.parent.name)
    return addons


def check_http(port: int, scheme: str = "http") -> int | None:
    url = f"{scheme}://127.0.0.1:{port}/"
    req = urllib.request.Request(url, method="GET")
    ctx = ssl._create_unverified_context() if scheme == "https" else None
    try:
        with urllib.request.urlopen(req, timeout=3, context=ctx) as resp:
            return int(resp.status)
    except urllib.error.HTTPError as exc:
        return int(exc.code)
    except Exception:
        return None


def container_running(name: str) -> bool:
    res = run_cmd(["docker", "inspect", "-f", "{{.State.Running}}", name])
    return res.returncode == 0 and res.stdout.strip() == "true"


def smoke_test_addon(slug: str, build: bool, prune: bool, timeout_s: int) -> tuple[bool, str]:
    addon_dir = REPO_ROOT / slug
    cfg_path = addon_dir / "config.yaml"
    dockerfile_path = addon_dir / "Dockerfile"
    if not cfg_path.is_file() or not dockerfile_path.is_file():
        return False, "missing config.yaml or Dockerfile"

    image_tag = f"{slug}-addon"
    container_name = f"{slug}-smoke"
    volume_name = f"{slug}-smoke-data"

    if build:
        print(f"=== Building {slug} ===")
        build_proc = subprocess.run(["docker", "build", "-t", image_tag, "."], cwd=addon_dir)
        if build_proc.returncode != 0:
            return False, f"docker build failed (exit {build_proc.returncode})"

    endpoint = detect_endpoint(cfg_path)
    scheme, container_port = endpoint if endpoint else ("http", None)
    host_port = free_host_port() if container_port else None

    run_cmd(["docker", "rm", "-f", container_name])
    run_cmd(["docker", "volume", "rm", volume_name])

    try:
        cmd = ["docker", "run", "-d", "--name", container_name, "-v", f"{volume_name}:/data"]
        if container_port and host_port:
            cmd += ["-p", f"{host_port}:{container_port}"]
        cmd.append(image_tag)

        print(f"=== Starting {container_name} (port {host_port}->{container_port}) ===")
        start_res = run_cmd(cmd)
        if start_res.returncode != 0:
            return False, f"docker run failed: {start_res.stderr.strip()}"

        deadline = time.monotonic() + timeout_s
        http_code: int | None = None
        running = False

        while time.monotonic() < deadline:
            running = container_running(container_name)
            if not running:
                break
            if host_port:
                http_code = check_http(host_port, scheme)
                if http_code is not None:
                    break
            else:
                time.sleep(5)
                running = container_running(container_name)
                break
            time.sleep(2)

        logs_res = run_cmd(["docker", "logs", "--tail", "15", container_name])
        if not running or (host_port and http_code is None):
            print(logs_res.stdout)
            print(logs_res.stderr, file=sys.stderr)
            return False, f"running={running} http={http_code}"

        return True, f"running={running} http={http_code}"
    finally:
        run_cmd(["docker", "rm", "-f", container_name])
        run_cmd(["docker", "volume", "rm", volume_name])
        if prune:
            run_cmd(["docker", "rmi", "-f", image_tag])


def main() -> int:
    parser = argparse.ArgumentParser(description="Build, smoke test, and prune Home Assistant add-ons.")
    parser.add_argument("addons", nargs="*", help="Add-on directory names to test (e.g. omniroute jackett)")
    parser.add_argument("--all", action="store_true", help="Smoke test all add-ons in the repository")
    parser.add_argument("--no-build", action="store_true", help="Skip docker build and test existing <slug>-addon images")
    parser.add_argument("--no-prune", action="store_true", help="Keep built <slug>-addon images and build cache after testing")
    parser.add_argument("--wait", type=int, default=60, help="Max seconds to wait for HTTP readiness per add-on (default: 60)")
    args = parser.parse_args()

    targets = discover_addons() if args.all else args.addons
    if not targets:
        parser.error("Specify one or more add-on slugs or pass --all")

    results: list[tuple[str, bool, str]] = []
    for slug in targets:
        ok, detail = smoke_test_addon(
            slug=slug,
            build=not args.no_build,
            prune=not args.no_prune,
            timeout_s=args.wait,
        )
        results.append((slug, ok, detail))
        status = "PASS" if ok else "FAIL"
        print(f"[{status}] {slug}: {detail}")

    if not args.no_prune:
        print("=== Pruning dangling images and build cache ===")
        run_cmd(["docker", "image", "prune", "-f"])
        run_cmd(["docker", "builder", "prune", "-f"])

    print("\n=== SUMMARY ===")
    failed = 0
    for slug, ok, detail in results:
        status = "PASS" if ok else "FAIL"
        print(f"{slug:16} {status:4}  {detail}")
        if not ok:
            failed += 1

    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
