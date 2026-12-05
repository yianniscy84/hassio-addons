# Home Assistant Add-on: Calibre-Web-Automated

Self-hosted e-book library and automated ingestion server combining Calibre-Web with automatic conversion, metadata enforcement, and Kobo/KOReader sync.

## Features

- **Automated Book Ingestion**: Drop EPUB, PDF, MOBI, AZW3, or CBZ files into the ingest folder for automatic conversion and import.
- **Format Conversion & Kepubify**: Built-in Calibre `ebook-convert` and `kepubify` support.
- **Kobo & KOReader Sync**: Native Kobo sync endpoint and bundled KOReader sync plugin.
- **OPDS & In-Browser Reader**: Read EPUB, PDF, and comics directly in the browser or via any OPDS e-reader app.
- **Direct Port Access**: Runs on dedicated host port `8083` (`http://<your-ha-ip>:8083/`).

See [DOCS.md](DOCS.md) for setup, storage options, and configuration details.
