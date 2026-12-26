# NEARIT — Near Indian Track (Live Indian Railways GPS Radar)

<p align="center">
  <a href="https://nearit.in"><img src="https://img.shields.io/badge/Live_Platform-nearit.in-0052CC?style=for-the-badge&logo=google-chrome&logoColor=white" alt="nearit.in" /></a>
  <img src="https://img.shields.io/badge/Platforms-PWA%20%2B%20Flutter%20Mobile-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="PWA + Flutter" />
  <img src="https://img.shields.io/badge/Telemetry-Real--Time%20GPS%20Radar-0D9488?style=for-the-badge" alt="Telemetry" />
</p>

> **Showcase Notice:** This repository serves as the public project overview and technical architecture showcase for **NEARIT (Near Indian Track)**. Production source code and deployment credentials are maintained privately.

---

## Overview

**NEARIT (Near Indian Track)** ([nearit.in](https://nearit.in)) is a real-time Indian Railways GPS train radar and live running-status platform available as both a **Progressive Web Application (PWA)** and a **native Flutter mobile application**. It visualizes over **2,000+ active passenger, express, and flagship trains** across the Indian Railways network with low-latency telemetry, interactive route tracking, and live coach composition details.

## Key Features

- **Live Vector Radar Map:** Interactive 60 FPS map of India displaying moving train markers, live direction headings, speed telemetry, and railway track geometry.
- **High-Speed Flagship Filters:** Instant filtering for flagship fleets including **Vande Bharat Express**, **Rajdhani**, **Shatabdi**, **Amrit Bharat**, **Tejas**, **Duronto**, and **Humsafar**.
- **"Trains Near Me" GPS Radar:** Native geolocation radar highlighting active trains and nearby railway crossings within a configurable radius.
- **Live Running Status & Coach Position:** Real-time station-by-station schedule tracking, delay metrics, and visual rake/coach layouts.
- **Cross-Platform Experience:** Responsive Glass-HUD web interface (light & dark themes, installable PWA) paired with a dedicated Flutter mobile client (`nearit_app`).

## Architecture Highlights

- **Zero-Delay Telemetry Engine:** Server-side in-memory caching layer that synchronizes upstream satellite-linked **ISRO RTIS** and **CRIS NTES** railway feeds on a short polling interval and serves compressed JSON payloads to concurrent users with sub-10ms response times.
- **PWA & Offline Readiness:** Service worker caching, manifest metadata, and mobile-first thumb ergonomics with draggable bottom sheets.
- **SEO & Structured Data:** Complete Indian rail search metadata, Open Graph cards, XML sitemaps, and `WebSite` JSON-LD structured data.
- **Containerized Delivery:** Dockerized telemetry backend behind Caddy/Nginx reverse proxy with automated HTTPS.

## Technology Stack

| Layer | Technologies |
|---|---|
| **Web Application (PWA)** | HTML5, Modern CSS (Glass-HUD Design System), Vanilla JS, OpenStreetMap Vector Tiles, Service Worker |
| **Mobile Application** | Flutter, Dart, Material UI |
| **Telemetry Backend** | Python, High-Throughput In-Memory Cache, Gzip Compression |
| **Infrastructure & DevOps** | Docker, Docker Compose, Caddy / Nginx Reverse Proxy |

---

*Built and maintained by **Vikash Dangi** ([@nearitofficial](https://github.com/nearitofficial)) — [nearit.in](https://nearit.in)*
