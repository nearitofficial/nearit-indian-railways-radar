# Changelog

All notable changes to **NEARIT — Near Indian Track** are documented in this file.

## [2.0.0] - 2026-12-26

### Added
- Public open-source release under the **MIT License**.
- Zero-dependency Python 3.12 multi-threaded telemetry & caching server (`server.py`) with gzip compression.
- Interactive 60 FPS Indian Railways live GPS radar PWA (`index.html`, `sw.js`, `manifest.json`) with Glass-HUD dark/light themes.
- Live endpoints for `/api/live-trains`, `/api/train/{trainNo}/live`, `/api/train/{trainNo}/consist`, `/api/train/{trainNo}/nearby`, `/api/search`, and `/api/health`.
- Flagship train fleet filters (Vande Bharat, Rajdhani, Shatabdi, Amrit Bharat, Duronto, Superfast) and "Trains Near Me" GPS radar.
- Production Docker (`Dockerfile`, `docker-compose.yml`), Nginx, Caddy, and systemd deployment templates.
- Automated `unittest` test suite (`tests/test_server.py`) and GitHub Actions CI workflow (`.github/workflows/ci.yml`).

### Security
- Removed all hardcoded API keys and infrastructure-specific hostnames/IPs; all credentials are strictly loaded from environment variables (`.env.example`).
