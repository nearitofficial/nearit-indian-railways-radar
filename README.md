# NEARIT — Near Indian Track (Live Indian Railways GPS Radar)

<p align="center">
  <a href="https://nearit.in"><img src="https://img.shields.io/badge/Live_App-nearit.in-0052CC?style=for-the-badge&logo=google-chrome&logoColor=white" alt="nearit.in" /></a>
  <a href="https://github.com/nearitofficial/nearit-indian-railways-radar/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/nearitofficial/nearit-indian-railways-radar/ci.yml?style=for-the-badge&label=CI" alt="CI Status" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-10B981?style=for-the-badge" alt="MIT License" /></a>
  <img src="https://img.shields.io/badge/Python-3.10%2B%20(Zero%20Deps)-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python Zero Dependencies" />
  <img src="https://img.shields.io/badge/PWA-Offline--Ready-5A0FC8?style=for-the-badge&logo=pwa&logoColor=white" alt="PWA" />
</p>

**NEARIT (Near Indian Track)** ([nearit.in](https://nearit.in)) is an open-source, zero-dependency, real-time **Indian Railways GPS Train Radar & Live Running Status Progressive Web Application (PWA)**. It tracks **2,000+ active passenger, express, and flagship trains** across India with sub-10ms cached telemetry, interactive map visualization, coach composition layouts, and "Trains Near Me" GPS radar.

---

## Features

- **60 FPS Live GPS Radar Map:** Interactive map of the Indian Railways network showing moving trains, directional headings, real-time speed telemetry, and track lines.
- **Flagship Fleet Isolation:** One-tap filtering for **Vande Bharat Express**, **Rajdhani**, **Shatabdi**, **Amrit Bharat**, **Tejas**, **Duronto**, and **Superfast** services.
- **Live Running Status & Coach Position:** Real-time station timetable progress, delay calculation, visual coach/rake layout, and crossing/overtaking nearby trains.
- **"Trains Near Me" Radar:** Browser geolocation radar locating active trains near your current coordinates.
- **Zero-Dependency Python Backend:** Thread-safe in-memory telemetry caching server (`server.py`) with gzip compression and server-side SEO meta rendering using only the Python standard library.
- **Installable Glass-HUD PWA:** Dark and light themes, service worker caching (`sw.js`), mobile-first bottom sheet UI, and structured `WebSite` JSON-LD SEO.

---

## Quick Start

### Option 1: Run Locally with Python (Zero `pip install` needed)

Requires **Python 3.10+**.

```bash
git clone https://github.com/nearitofficial/nearit-indian-railways-radar.git
cd nearit-indian-railways-radar
cp .env.example .env
python3 server.py
```

Open **http://localhost:3000** in your browser.

### Option 2: Run with Docker Compose

```bash
cp .env.example .env
docker compose up -d --build
```

The service listens on port `3010` (mapped to container port `3000`).

---

## Environment Variables

Copy `.env.example` to `.env` (never commit `.env`):

| Variable | Default | Description |
|---|---|---|
| `PORT` | `3000` | Port that `server.py` listens on |
| `RAILRADAR_API_KEY` | *(empty)* | Optional API key for upstream RailRadar endpoints |

---

## API Endpoints

| Endpoint | Method | Description |
|---|---|---|
| `/` | `GET` | SEO-rendered NEARIT PWA frontend (gzip-compressed) |
| `/api/health` | `GET` | Service health and cache status JSON |
| `/api/live-trains` | `GET` | Cached live active trains feed (supports viewport & category filters) |
| `/api/train/<trainNo>/live` | `GET` | Real-time running status, delay & station schedule for a train |
| `/api/train/<trainNo>/consist` | `GET` | Coach position & rake composition layout |
| `/api/train/<trainNo>/nearby` | `GET` | Crossing, ahead, and behind trains along the route |
| `/api/search?q=<query>` | `GET` | Instant train number or train name search |

---

## Project Structure

```text
.
├── server.py                # Zero-dependency multi-threaded HTTP & telemetry caching server
├── index.html               # Interactive Leaflet + Glass-HUD PWA frontend
├── sw.js                    # Service worker for PWA caching
├── manifest.json            # Web app manifest & shortcuts
├── assets/                  # Official SVG logos, PWA icons, Leaflet CSS/JS, OG image
├── data/                    # India boundary GeoJSON, track geometry, train & schedule metadata
├── deploy/                  # Production Nginx, Caddy, systemd & VPS deployment templates
├── docs/PRD.md              # Product Requirements & Architecture Document
├── tests/test_server.py     # Automated unit & HTTP smoke test suite
├── Dockerfile               # Production Python 3.12 Slim container
└── docker-compose.yml       # Docker Compose orchestration
```

---

## Testing & CI

Run the automated test suite locally:

```bash
python3 -m py_compile server.py tests/test_server.py
python3 -m unittest discover -s tests -v
```

GitHub Actions (`.github/workflows/ci.yml`) automatically runs syntax validation, unit & HTTP smoke tests across Python 3.11 and 3.12, and secret-hygiene checks on every push and pull request.

---

## Contributing & Security

- Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening pull requests.
- Read [SECURITY.md](SECURITY.md) for responsible vulnerability disclosure.
- Licensed under the [MIT License](LICENSE).

---

*Maintained by **Vikash Dangi** ([@nearitofficial](https://github.com/nearitofficial)) — [nearit.in](https://nearit.in)*
