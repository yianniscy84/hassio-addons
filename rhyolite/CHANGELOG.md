# Changelog

## 0.6.0-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.5.0` to `v0.6.0`.
- **v0.6.0 highlights:** JSON Canvas (`.canvas`) creator, viewer, and editor (text cards, Markdown note preview cards with collapsed YAML properties, images, links, groups, arrows, drag-to-connect ports, Undo/Redo, fit-to-view on load, and right-click context menu); matching vertical control rails on Canvas and Graph with floating options drawer; inline PDF tabs with Open and Download controls; searchable vault folder picker modal across all 5 Settings folder inputs; auto-hide Inspector on Canvas, Calendar, Graph, and PDF views; Local Graph expand opens directly in Local scope; active `.canvas`/`.pdf` highlight in File Tree; isolated note scrolling inside Canvas cards; frontmatter parsing fix for mid-body `---` blocks; URL sync for `.canvas` and `.pdf` tabs.

## 0.5.0-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.4.5` to `v0.5.0`.
- **v0.5.0 highlights:** Saved searches with case/whole-word/date filters and expandable backlink context; Global Search & Replace modal with line diff preview; Tag Rename & Merge across frontmatter and body; template variables (`{{date}}`, `{{time}}`, `{{title}}`, `{{folder}}`, `{{prompt:Field}}`) and `/template` picker; redesigned Calendar view with day navigation; inline PDF embed viewer (`?inline=1`); Quick Capture modal (`Ctrl+Shift+C`); collapsible inline Properties card; Typewriter mode, collapsible Markdown headings, HTML-to-Markdown paste, SHA-256 attachment deduplication, and opt-in PNG-to-WebP compression; batch WebP Image Converter in Settings; redesigned Appearance settings (Color mode inline with `Contrast` icon, Slate/Midnight/Plum surfaces, custom hex surface and accent pickers); Reindex vault confirmation toast; themed CodeMirror Find/Replace bar; major codebase modularization across backend and frontend.

## 0.4.5-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.4.4` to `v0.4.5`.
- **v0.4.5 highlights:** Dedicated Vault Management tab and clearer Settings scope split (This Device / Vault / Access) with split Account & Security tabs; Graph View and Calendar as first-class tabs with Obsidian-style collapsible drawer (`Filters` with `path:`/`-path:`/`tag:` queries, `Groups`, `Display`, `Forces`) and `mtime`-based Timelapse playback; collapsible Local Graph panel docked in the right Inspector sidebar; Obsidian-style inline Properties editor in Preview/Split views with type icons and URL links; callout picker and collapsible callouts, footnotes with back-link jumps, `[[#Heading]]` scrolling, Format Markdown command, and opt-in Outline drag-to-reorder; Duplicate action in the note context menu; polished grouped SVG table editor toolbar with inline sort icons, visual alignment, and fixed sort toggle; removed 30 unused English/Greek translation keys.

## 0.4.4-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.4.3` to `v0.4.4`.
- **v0.4.4 highlights:** Reorganized Settings (General, Notes & Files, File Tree) with section cards and "This device" label on Default view mode; optional folder notes (`Projects/Projects.md`) with hide and auto-create options; open existing folder as vault in place with optional `VAULT_OPEN_ROOTS` restriction; closing a vault now removes it cleanly while keeping files on disk (`.rhyolite-vaults.json`); YAML frontmatter properties editor in the Inspector with alias resolution in wikilinks, autocomplete, and Quick Switcher; immediate Default view mode switching.

## 0.4.3-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.4.2` to `v0.4.3`.
- **v0.4.3 highlights:** Interactive table editor with in-place editing, sorting, row and column controls, CSV/TSV paste, a table toolbar, and auto-format on save; heading shortcuts (`Ctrl+Alt+1` to `Ctrl+Alt+6` and `Ctrl+Alt+0`) with H5/H6 and shortcut hints; cleaner sidebar with larger segmented navigation tabs, no Files toolbar, richer folder and empty-area context menus, and empty-vault create tiles; faster file moves and indexing; editor rendering, autosave, live disk update, vault access, and UI fixes.

## 0.4.2-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.4.1` to `v0.4.2`.
- **v0.4.2 highlights:** Multi-select in the file tree (`Ctrl`/`Shift`-click with batch Move/Trash), searchable **Move to...** folder picker (`Ctrl+Shift+M`), right-click context menus on sidebar rows (inline hover icons removed) and open tabs, drop sidebar items into the editor as wikilinks, external `.md`/image drag-and-drop import, move undo toast with collision choices, drag hover auto-expand, tab reordering and `Ctrl+Shift+T` reopen, clickable breadcrumbs, Recent notes in Quick Switcher, note menu copy actions, distraction-free focus mode (`Ctrl+Shift+F`), keyboard shortcut help (`?` / `Ctrl+/`), unsaved indicator, last saved time and vault health counts in the status bar, create note from broken link, trash retention cleanup with preview, template-aware orphan check, and complete English/Greek translations.

## 0.4.1-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.4.0` to `v0.4.1`.
- **v0.4.1 highlights:** Visual theme gallery with segmented Light/Dark/System switcher, enhanced Markdown editor toolbar with image picker and resize presets, two-way split scroll sync, visible editing cursor, embed link fix, serialized save queue, WCAG 2.2 AA accessibility fixes (`useFocusTrap`, focus rings, skip link, live regions), orphaned attachment detection and single/batch move-to-trash, non-blocking coalesced reindex, root URL retention, main-screen version badge, and missing English/Greek translations including theme palette names.

## 0.4.0-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.3.7` to `v0.4.0`.
- **v0.3.8 to v0.4.0 highlights:** Vault Info & Maintenance tab, expandable Mermaid diagram viewer (`DiagramLightbox`), per-vault ignored folders, vault nicknames, mount-point guard, create sample vault button, reorganized Settings with search and Trash tab, split device/vault preferences, CodeMirror font/line-spacing/line-number fixes, dark theme divider and gutter styling, `POST /api/vaults/sample` empty-body fix, and CI/test fixes.

## 0.3.7-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.3.3` to `v0.3.7`.
- **On-demand sample vault (`v0.3.6`):** Removed startup auto-seeding of `Sample` from `run.sh`; the sample vault is now created on demand via onboarding (`POST /api/vaults/sample`) while keeping `/app/sample_vault` in the image.
- **v0.3.4 to v0.3.7 highlights:** Per-vault permissions (`Hidden`, `Read only`, `Read & write`), per-user active vault tracking, sample vault onboarding modal, redesigned auth brand panel, complete English/Greek i18n, Greek dropdown fix, read-only settings lock, `lucide-react` `1.98.0`, and upstream conversion to a pure Docker repo (HAOS packaging remains here).

## 0.3.3-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) from `v0.2.2` to `v0.3.3`.
- **In-app authentication & multi-user roles (`3f2f0dc`):** Removed `auth_username` and `auth_password` add-on options. Users, scrypt-hashed passwords, `admin`/`member` roles, and optional per-user vault directories are now configured inside the UI and persisted in `/data/auth.json`. `auth_secret` is always auto-generated and persisted under `/data/auth_secret` when left empty.
- **Sample vault seeding:** Copies upstream `sample_vault` into `/app/sample_vault` and seeds `${VAULTS_DIR}/Sample` on first boot (falling back to `Default/Welcome.md`).
- **v0.3.0 to v0.3.3 highlights:** Calendar, trash, export, search, tasks, product tour, PWA, CI, full-screen/modal Settings, Backup tab, zip import, i18n, shared UI primitives, compact top bar, hide attachments toggle, decluttered sidebar with edge collapse handles, and pinned Python dependencies.

## 0.2.2-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) to `v0.2.2`.
- Security hardening (`e72b167`): path safety, auth hardening, upload validation, response headers, and `DOMPurify` sanitization for Mermaid SVG rendering.
- `AGPL-3.0` license doc fixes (`b110c67`) and refreshed README (`f02d758`).

## 0.2.1-ha

- Initial Home Assistant add-on release packaging [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) `v0.2.1` (`amd64`, `aarch64`, `armv7`).
- Direct host port `8090` (no Ingress).
- Supports multi-vault mode (`/share/rhyolite`) and single-vault override (`/share/obsidian`).
- Optional authentication (`auth_username`, `auth_password`, auto-persisted `auth_secret`, `auth_cookie_secure`) and `read_only` mode.
- Includes `translations/en.yaml` for user-friendly configuration labels in the HAOS UI.
