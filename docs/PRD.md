# Product Requirements Document (PRD): NEARIT (Near Indian Track)
**Document Version:** 2.0.0  
**Target Code Generation Tool:** Anthropic Claude Code / Autonomous AI Software Engineer  
**Brand Name:** NEARIT  
**Tagline:** Near Indian Track — Live GPS Indian Railways Train Radar & Track Telemetry  
**Production Domain:** `nearit.in`  
**Application Type:** Progressive Web Application (PWA) + High-Throughput Real-Time Telemetry Microservice  

---

## 1. Executive Summary & Vision

### 1.1 Product Purpose
NEARIT (`nearit.in`) is a lightning-fast, zero-delay live train radar web application for the Indian Railways network. It tracks and visualizes over **2,000+ active passenger, freight, and flagship express trains** across the Indian subcontinent in real time with sub-second latency.

Using satellite-linked **ISRO RTIS (Real-Time Train Information System)** and **CRIS NTES (National Train Enquiry System)** telemetry, NEARIT gives rail travelers, daily commuters, and railfans:
1. **Radar Map View:** An interactive, 60 FPS vector map of India with live moving train markers, orientation headings, speedometers, and track lines.
2. **Zero-Delay Telemetry:** A server-side in-memory caching engine that syncs upstream railway GPS feeds every 5 seconds and serves gzip-compressed payloads to thousands of concurrent users in under 10 milliseconds.
3. **Flagship Fleet Radars:** One-click isolation of high-speed flagship trains including Vande Bharat Express, Rajdhani, Shatabdi, Amrit Bharat, Tejas, Duronto, and Humsafar.
4. **"Trains Near Me" Radar:** Native GPS geolocation showing all running trains within a 15–50 km radius of the traveler.
5. **Modern Glassmorphic UI:** A dark/light responsive interface designed for mobile-first thumb ergonomics, featuring draggable bottom sheets, HUD telemetry gauges, and installable PWA capabilities.

---

## 2. Brand Identity & Design System

### 2.1 Brand Tokens
- **Brand Name:** NEARIT
- **Long Name:** NEARIT - Near Indian Track
- **Core Domain:** `nearit.in`
- **Theme Concept:** Aerospace & High-Speed Transit Radar with Ultra-Refined Frosted Glassmorphism (Glass-HUD).

### 2.2 Color Palette & Design Tokens

```css
:root {
  /* --- Light Theme (Clean Silver Ice) --- */
  --b1: #f4f7fb;                  /* Background gradient start */
  --b2: #e9eef5;                  /* Background gradient end */
  --tx: #0f172a;                  /* Primary text (Slate 900) */
  --mu: #64748b;                  /* Muted text (Slate 500) */
  --gl: rgba(255, 255, 255, 0.80);/* Frosted glass backdrop */
  --gs: rgba(255, 255, 255, 0.90);/* Solid sheet glass */
  --gb: rgba(255, 255, 255, 0.90);/* Glass border */
  --sh: 0 10px 30px rgba(15, 23, 42, 0.08); /* Standard glass shadow */
  --ssh: 0 20px 50px rgba(15, 23, 42, 0.12);/* Bottom sheet shadow */
  --ac: #0052cc;                  /* Primary Accent (Indian Railways Royal Blue) */
  --on: #ffffff;                  /* Text on accent */
  --tk: #334155;                  /* Track lines stroke */
  --cd: #ffffff;                  /* Card background */
  --num: #0f172a;                 /* Speedometer number */
  --vb: #ff5722;                  /* Vande Bharat Saffron Accent */
  --raj: #dc2626;                 /* Rajdhani Red */
  --sht: #2563eb;                 /* Shatabdi Blue */
  --sf: #059669;                  /* Superfast Emerald Green */
  --amr: #f59e0b;                 /* Amrit Bharat Amber */
  --pg: #dcfce7;                  /* Live pill badge bg */
  --pt: #047857;                  /* Live pill text */
  --tl: #0d9488;                  /* Telemetry teal */
  --ln: rgba(15, 23, 42, 0.10);   /* Subtle hairline dividers */
  color-scheme: light;
}

[data-t="dark"] {
  /* --- Dark Theme (Cyber-Radar Cockpit) --- */
  --b1: #050c18;                  /* Deep space navy */
  --b2: #0a192f;                  /* Midnight ocean */
  --tx: #ffffff;                  /* Crisp white text */
  --mu: #8aa0bd;                  /* Muted steel */
  --gl: rgba(12, 26, 48, 0.70);   /* Deep glass with blur */
  --gs: rgba(10, 24, 46, 0.88);   /* Dark modal glass */
  --gb: rgba(255, 255, 255, 0.14);/* Subtle luminous glass border */
  --sh: 0 10px 30px rgba(0, 0, 0, 0.45);
  --ssh: 0 -10px 50px rgba(0, 0, 0, 0.50);
  --ac: #00e5ff;                  /* Neon Cyan Radar Accent */
  --on: #06121f;                  /* Contrast dark on neon */
  --tk: #5b7a9e;                  /* Luminous track network */
  --cd: rgba(255, 255, 255, 0.06);/* Translucent card fill */
  --num: #00e5ff;                 /* Neon speedometer readout */
  --raj: #ef4444;                 /* Electric Crimson */
  --sht: #00e5ff;                 /* Cyan Shatabdi */
  --pg: rgba(16, 185, 129, 0.16); /* Pulse glow bg */
  --pt: #34d399;                  /* Mint green live indicator */
  --tl: #00e5ff;                  /* Telemetry cyan */
  --ln: rgba(255, 255, 255, 0.10);/* Luminous dividers */
  color-scheme: dark;
}
```

### 2.3 Typography
- **Primary Body Font:** `Inter`, `-apple-system`, `BlinkMacSystemFont`, `Segoe UI`, `Roboto`, `sans-serif` (Weights: 400, 500, 600, 700, 800)
- **Monospace Telemetry Font:** `JetBrains Mono`, `SF Mono`, `monospace` (Weights: 500, 700) for Speed, Train Numbers, Bearing degrees, and Lat/Lon coordinates.

### 2.4 Brand Assets
- `assets/logo.svg`: Base brandmark SVG
- `assets/logo-primary.svg`: Primary dark-on-light vector brandmark for Light Mode
- `assets/logo-reverse-on-dark.svg`: High-contrast luminous vector brandmark for Dark Mode
- `assets/logo-animated-light.svg` & `assets/logo-animated-dark.svg`: Interactive pulsating antenna radar SVGs
- `assets/favicon.png`: 32x32px clean icon
- `assets/icon-192.png`: 192x192px Android Chrome PWA Icon (Maskable)
- `assets/icon-512.png`: 512x512px High-Res PWA Icon (Maskable)
- `assets/apple-touch-icon.png`: 180x180px iOS Safari Home Screen icon

---

## 3. System Architecture & Components

```
+---------------------------------------------------------------------------------+
|                                USER INTERFACE (PWA)                             |
|  [Glassmorphic Header] -> [Search / Autocomplete] -> [Category Filter Pills]   |
|  [Vector Map Engine (60 FPS)] <-> [Interactive Train Markers with Heading & Radar]|
|  [Live Speedometer HUD] -> [Draggable Bottom Sheet] -> [PWA Install Modal]     |
|                                     |                                           |
|       Service Worker (Cache-First Assets, Network-Only Telemetry, Offline Mode) |
+---------------------------------------------------------------------------------+
                                      | Fetch /api/live-trains (Gzip, sub-10ms)
                                      v
+---------------------------------------------------------------------------------+
|                       NEARIT TELEMETRY SERVER (Python / Node)                   |
|  - Threading HTTP Server / Express Fastify                                      |
|  - Real-Time ISRO RTIS / NTES Upstream Sync Worker (Background Daemon: 5s)      |
|  - Coordinate Normalizer, Bounding Box Validator & Deduplicator                 |
|  - Thread-Safe Dual In-Memory Cache (Raw JSON + Pre-compressed Gzip)             |
|  - Fallback Engine (Graceful switch to data/active_trains.json on network drop) |
+---------------------------------------------------------------------------------+
        |                                                 ^
        | Background Sync (every 5 sec)                   | Session Handshake
        v                                                 |
+---------------------------------------------------------------------------------+
|                 UPSTREAM SATELLITE & TELEMETRY SOURCES                          |
|  - ISRO RTIS GPS Hardware installed in Indian Railways Locomotives              |
|  - CRIS NTES Central Telemetry Stream (RailRadar Engine)                        |
+---------------------------------------------------------------------------------+
```

---

## 4. Frontend UI / UX Specifications

### 4.1 Application Shell (`index.html`)
The application is structured into 7 core layers layered with distinct z-indexes:

| Layer | Component ID | Description | Z-Index |
|---|---|---|---|
| 0 | `#map` | Fullscreen Interactive Map Canvas / SVG with Tracks, Rivers, Stations & Markers | 1 |
| 1 | `#top` | Safe-area Top Bar with Status Bar, Glass Header, Logo, Search, & Category Pills | 100 |
| 2 | `#fab` | Floating Action Control Stack (Zoom In, Zoom Out, Radar Scan, Center Location) | 60 |
| 3 | `#loc` | GPS Location Pill showing nearest landmark/station within range | 60 |
| 4 | `#sheet` | Telemetry Bottom Sheet (Mobile) / Left Floating HUD Panel (Desktop >= 700px) | 70 |
| 5 | `#panel` | Full-height Explorer Slide-up Sheet (Station Board, Flagships, Saved) | 80 |
| 6 | `#nav` | Floating Glass Navigation Bar (5-item thumb dock) | 90 |
| 7 | `#splash` | Instant-dismiss Splash Screen with Brand Logo & Progress Bar | 1000 |
| 8 | `#install-modal` | Custom Smart PWA Install Guide Modal (iOS / Android / Windows tabs) | 500 |

### 4.2 Top Bar & Search Experience
- **Header:**
  - Left: Hamburger Menu Button (`#mn`) triggering the Settings & Appearance Drawer.
  - Center: Dynamic Brand Logo (`#logo`) swapping between `logo-primary.svg` (Light) and `logo-reverse-on-dark.svg` (Dark).
  - Right: Pulsing Live Indicator Badge (`.live`) displaying `RTIS GPS LIVE` with active glowing dot and train counter.
- **Search Bar (`#sr`):**
  - Integrated search input with placeholder: `"Search train no, name, station (e.g. 12951, Vande)..."`
  - Instant client-side fuzzy search across 2,000+ cached trains with debounced (150ms) filter.
  - Keyboard shortcut: `/` or `Ctrl+K` focuses search input immediately.
- **Category Filter Pills Bar (`#pills`):**
  Horizontal swipeable list with animated selection indicator and active train counts:
  - `ALL`: All running trains (1,900+ trains)
  - `NEAR ME`: Geolocation filter within 50 km radius
  - `VANDE BHARAT`: Category `VNDB` (Saffron `#ff5722` badge)
  - `RAJDHANI`: Category `RAJ` (Red `#ef4444` badge)
  - `SHATABDI`: Category `SHT` (Cyan/Blue `#00e5ff` badge)
  - `AMRIT BHARAT`: Category `AMTB` (Orange `#f59e0b` badge)
  - `SUPERFAST`: Category `SUF` (Emerald Green `#059669` badge)
  - `PASSENGER / MEMU`: Category `PAS` (Purple badge)
  - `SPECIALS`: Category `SPECIAL` (Pink badge)

### 4.3 Interactive Vector Map Engine
The map is designed for extreme performance on mobile GPUs without requiring heavy external tiles:
1. **Map Coordinates:** Standard Mercator Projection mapped to India's bounding coordinates:
   - Latitude: `8.0° N` to `37.0° N`
   - Longitude: `68.0° E` to `97.5° E`
2. **Track Network:** Pre-rendered SVG paths representing the Golden Quadrilateral, North-South, and East-West railway corridors.
3. **Train Marker Rendering:**
   - Smooth transform coordinates with CSS hardware acceleration (`will-change: transform`).
   - SVG train arrow pointing along the exact `heading` angle (0° to 360°).
   - Pulsating radar beacon (`.rad`) radiating every 3.2s from selected trains.
   - Distinct color-coded halo corresponding to the train category (e.g., Saffron for Vande Bharat, Crimson for Rajdhani).
4. **Desktop Support (Responsive Breakpoint: `>= 700px`):**
   - Bottom sheet transforms seamlessly into a left-docked cockpit HUD (`width: 380px`).
   - Navigation dock moves to bottom center with optimized desktop padding.

### 4.4 Live Train Telemetry Bottom Sheet (`#sheet`)
When a train marker or search result is tapped, `#sheet` springs into view:
1. **Header Row:**
   - Train Number (e.g., `12002`) & Name (`Bhopal Shatabdi Express`)
   - Category Badge (e.g., `SHATABDI EXPRESS`)
   - Delay Status Pill: `On Time` (Green `#10b981`) or `42 min late` (Red/Amber `#f59e0b`)
2. **Speedometer Circular HUD (`.gz`):**
   - SVG circular gauge showing real-time speed in `km/h`.
   - Large digital JetBrains Mono numeric readout (`0` to `160 km/h`).
   - Sub-label with current operating status (`Cruising`, `Decelerating`, `Halted`).
3. **Telemetry Key-Value Grid (`.kv`):**
   - `Next Halt`: Station Code and Platform Number (e.g., `GWL - Platform 2`).
   - `Distance`: Remaining distance in kilometers (e.g., `14.2 km to next halt`).
   - `Bearing / Heading`: Direction (e.g., `184° South`).
   - `Telemetry Source`: `ISRO RTIS Locomotive Satellite Link`.
4. **Interactive Route Progress Bar (`.rtk`):**
   - Source Station -> Live Moving Locomotive Icon -> Destination Station.
   - Percentage completion bar.

### 4.5 PWA Smart Installation Modal (`#install-modal`)
Native, frictionless multi-platform install guide:
- Automatically detects the user agent (iOS Safari, Android Chrome/Edge, Windows/macOS Desktop).
- **iOS Safari Tab:** Shows 3-step visual walkthrough: Tap the Share button ➔ Scroll down ➔ Tap "Add to Home Screen".
- **Android Tab:** Triggers `beforeinstallprompt` event with a prominent "Install App" button.
- **Desktop Tab:** Instructions for Chrome/Edge app icon in address bar.

---

## 5. Backend API & Telemetry Engine Specifications

### 5.1 Technology Choice & Performance Goals
- **Primary Implementation:** Python 3.12+ (Standard Library `http.server.ThreadingHTTPServer` + `gzip` + `urllib`) or Node.js 20+ (Fastify / Express).
- **Zero-Dependency Goal:** The backend can run on any stock Linux VPS with zero heavy pip/npm dependencies, maximizing stability and security.
- **Latency Target:** Client response time `< 10ms` for 2,000+ trains.

### 5.2 Real Upstream Telemetry Handshake
The backend connects directly to the Indian Railways telemetry infrastructure through the following 2-step handshake:

```python
UPSTREAM_HEADERS = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    'Referer': 'https://railjournal.in/Railradar.php',
    'Accept': 'application/json, text/javascript, */*; q=0.01',
    'X-Requested-With': 'XMLHttpRequest'
}

# STEP 1: Handshake and acquire dynamic session token
TOKEN_URL = 'https://railjournal.in/Railradar.php?action=init_token'

# STEP 2: Fetch live RTIS GPS feed with secure token
DATA_URL = 'https://railjournal.in/api/get_active_trains_location.php?schema=web-v1'
```

### 5.2.1 Official RailRadar v1 API Integration
NEARIT integrates the official RailRadar API for granular per-train real-time tracking, delay predictions, coach positions, and GeoJSON route polylines:
- **Base URL:** `https://api.railradar.in/v1`
- **Bearer API Key:** `<YOUR_RAILRADAR_API_KEY>`
- **Authentication Header:** `Authorization: Bearer <API_KEY>`

#### Upstream RailRadar Endpoints:
1. `GET /v1/trains/{trainNumber}/live`: Full real-time train status, speed, bearing, current station status, delay minutes, next halt, and complete halt schedule with platform and delay information.
2. `GET /v1/trains/{trainNumber}/route`: Official high-precision GeoJSON `LineString` route polyline across India.
3. `GET /v1/trains/search?q={query}`: High-speed fuzzy search across Indian Railways database.

#### Rate Limiting & Proxy Architecture:
To prevent client IP exposure and upstream HTTP 429 (`Too Many Requests`) errors, NEARIT microservice proxies all train requests through `/api/train/{train_no}/live` and `/api/train/{train_no}/route` with a thread-safe in-memory cache:
- `/live` endpoint TTL: 15 seconds
- `/route` endpoint TTL: 3,600 seconds (1 hour)

### 5.3 Upstream Telemetry Ingestion Algorithm
Every 5 seconds, the background thread executes:
1. Performs HTTP GET on `TOKEN_URL` to receive `{"status": true, "token": "<session_token>"}`.
2. Performs HTTP GET on `DATA_URL` passing `X-Secure-Token: <session_token>`.
3. Validates and cleanses each train record:
   - Must have valid `train_no`, `train_name`, `lat`, and `lon`.
   - Geo-fencing filter: Must reside within India's Bounding Box (`8.0 <= lat <= 36.5` and `68.0 <= lon <= 97.5`).
   - Normalizes speed (`projection_speed_kmh` or `speed`).
   - Normalizes heading (0° to 360°).
   - Normalizes train category based on train number and name keywords:
     - `VNDB`: Vande Bharat
     - `AMTB`: Amrit Bharat
     - `RAJ`: Rajdhani
     - `SHT`: Shatabdi / Jan Shatabdi
     - `TEJ`: Tejas Express
     - `DRNT`: Duronto Express
     - `HMSF`: Humsafar Express
     - `SUF`: Superfast Express
     - `PAS`: Passenger / MEMU / EMU / DEMU
     - `SPECIAL`: Festival / Puja Special
     - `EXP`: Standard Mail / Express
4. Generates deduplicated array of clean train objects.
5. In-Memory Double Caching:
   - Serializes payload to raw JSON bytes.
   - Pre-compresses raw bytes with `gzip.compress(..., compresslevel=6)`.
   - Stores both in global thread-locked cache variables along with timestamp.
6. Error Handling:
   - If upstream handshake fails (network timeout or upstream 503), the server logs the error, retains the existing memory cache, and serves it without interruption.
   - If memory cache is cold and empty on boot, loads fallback data from `data/active_trains.json`.

### 5.4 Public API Endpoints

#### Endpoint 1: Active Live Trains
- **Route:** `GET /api/live-trains`
- **Headers Handled:** Supports `Accept-Encoding: gzip`.
- **Response Headers:**
  ```http
  Content-Type: application/json
  Access-Control-Allow-Origin: *
  Cache-Control: no-cache, no-store, must-revalidate
  Content-Encoding: gzip (if requested)
  ```
- **Response Schema:**
  ```json
  {
    "status": true,
    "source": "live_upstream",
    "timestamp": 1731785000,
    "count": 1962,
    "data": [
      {
        "train_no": "20901",
        "name": "VANDE BHARAT EXP",
        "lat": 19.38214,
        "lon": 72.82911,
        "speed": 128.5,
        "heading": 348.0,
        "next_station": "ST",
        "type": "VNDB",
        "raw_type": "VNDB",
        "updated_at": "Live RTIS",
        "source": "ISRO RTIS / NTES"
      }
    ]
  }
  ```

#### Endpoint 2: Telemetry Server Health
- **Route:** `GET /api/health`
- **Response:**
  ```json
  {
    "status": "healthy",
    "service": "NEARIT Telemetry Server",
    "active_trains": 1962,
    "last_sync_age_sec": 1.4
  }
  ```

#### Endpoint 3: Train Schedule & Route Polyline (Extended)
- **Route:** `GET /api/train/{train_no}`
- **Response Schema:**
  ```json
  {
    "train_no": "12951",
    "name": "Mumbai Tejas Rajdhani Express",
    "source": "MMCT",
    "dest": "NDLS",
    "schedule": [
      {
        "station_code": "MMCT",
        "station_name": "Mumbai Central",
        "arrival": "17:00",
        "departure": "17:00",
        "distance_km": 0,
        "platform": "1",
        "status": "Departed"
      },
      {
        "station_code": "BVI",
        "station_name": "Borivali",
        "arrival": "17:22",
        "departure": "17:24",
        "distance_km": 30,
        "platform": "6",
        "status": "Departed"
      },
      {
        "station_code": "ST",
        "station_name": "Surat",
        "arrival": "19:43",
        "departure": "19:48",
        "distance_km": 263,
        "platform": "1",
        "status": "Approaching"
      }
    ]
  }
  ```

#### Endpoint 4: Geospatial "Trains Near Me"
- **Route:** `GET /api/near-me?lat={latitude}&lon={longitude}&radius={km}`
- **Query Parameters:**
  - `lat`: float (e.g., `28.6139`)
  - `lon`: float (e.g., `77.2090`)
  - `radius`: float (default `50`, max `150`)
- **Calculation:** Haversine formula on active in-memory train coordinates.
- **Response:** Returns list of trains sorted ascending by straight-line distance in km.

---

## 6. Database & Persistence Architecture

For enterprise scaling, historical delay analytics, and static timetable lookups, NEARIT supports both lightweight file-based storage and relational PostgreSQL with PostGIS:

### 6.1 PostgreSQL / PostGIS Schema

```sql
-- Stations Master Table
CREATE TABLE stations (
    code VARCHAR(10) PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    state VARCHAR(50),
    zone VARCHAR(10),
    division VARCHAR(10),
    latitude NUMERIC(9, 6) NOT NULL,
    longitude NUMERIC(9, 6) NOT NULL,
    geom GEOMETRY(Point, 4326) GENERATED ALWAYS AS (ST_SetSRID(ST_MakePoint(longitude, latitude), 4326)) STORED
);
CREATE INDEX idx_stations_geom ON stations USING GIST(geom);

-- Trains Master Table
CREATE TABLE trains (
    train_no VARCHAR(10) PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    train_type VARCHAR(20) NOT NULL,
    source_station_code VARCHAR(10) REFERENCES stations(code),
    dest_station_code VARCHAR(10) REFERENCES stations(code),
    runs_mon BOOLEAN DEFAULT TRUE,
    runs_tue BOOLEAN DEFAULT TRUE,
    runs_wed BOOLEAN DEFAULT TRUE,
    runs_thu BOOLEAN DEFAULT TRUE,
    runs_fri BOOLEAN DEFAULT TRUE,
    runs_sat BOOLEAN DEFAULT TRUE,
    runs_sun BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Timetable / Stop Schedules Table
CREATE TABLE train_schedules (
    id SERIAL PRIMARY KEY,
    train_no VARCHAR(10) REFERENCES trains(train_no) ON DELETE CASCADE,
    stop_sequence INT NOT NULL,
    station_code VARCHAR(10) REFERENCES stations(code),
    arrival_time TIME,
    departure_time TIME,
    distance_km NUMERIC(7, 2),
    day_count INT DEFAULT 1,
    platform VARCHAR(10),
    UNIQUE(train_no, stop_sequence)
);
CREATE INDEX idx_train_schedules_lookup ON train_schedules(train_no, station_code);

-- Telemetry Snapshot Archive (TimescaleDB hypertable for delay analytics)
CREATE TABLE telemetry_snapshots (
    recorded_at TIMESTAMP WITH TIME ZONE NOT NULL,
    train_no VARCHAR(10) NOT NULL,
    latitude NUMERIC(9, 6) NOT NULL,
    longitude NUMERIC(9, 6) NOT NULL,
    speed NUMERIC(5, 2),
    heading NUMERIC(5, 2),
    delay_minutes INT DEFAULT 0,
    next_station_code VARCHAR(10),
    geom GEOMETRY(Point, 4326) GENERATED ALWAYS AS (ST_SetSRID(ST_MakePoint(longitude, latitude), 4326)) STORED
);
CREATE INDEX idx_telemetry_train_time ON telemetry_snapshots(train_no, recorded_at DESC);
CREATE INDEX idx_telemetry_geom ON telemetry_snapshots USING GIST(geom);
```

### 6.2 High-Speed "Trains Near Me" Spatial Query
```sql
SELECT 
    t.train_no, 
    t.name, 
    s.speed, 
    s.heading, 
    ROUND((ST_Distance(s.geom::geography, ST_SetSRID(ST_MakePoint(:user_lon, :user_lat), 4326)::geography) / 1000)::numeric, 1) AS distance_km
FROM telemetry_snapshots s
JOIN trains t ON s.train_no = t.train_no
WHERE ST_DWithin(s.geom::geography, ST_SetSRID(ST_MakePoint(:user_lon, :user_lat), 4326)::geography, :radius_meters)
ORDER BY distance_km ASC
LIMIT 50;
```

---

## 7. Service Worker & Offline PWA Specification

### 7.1 Cache Strategy (`sw.js`)
- **Cache Name:** `nearit-v2`
- **Strategy:**
  1. **HTML Navigation Requests (`mode: 'navigate'`):** Network-First. Always tries to fetch fresh HTML to reflect instantaneous fixes and feature updates, falling back to cached `/index.html` if offline.
  2. **Static Core Assets (`STATIC_ASSETS`):** Stale-While-Revalidate.
     ```javascript
     const STATIC_ASSETS = [
       '/',
       '/index.html',
       '/manifest.json',
       '/assets/favicon.png',
       '/assets/icon-192.png',
       '/assets/icon-512.png',
       '/assets/apple-touch-icon.png',
       '/assets/logo-primary.svg',
       '/assets/logo-reverse-on-dark.svg',
       '/assets/logo-animated-light.svg',
       '/assets/logo-animated-dark.svg'
     ];
     ```
  3. **Live Telemetry API (`/api/`):** Network-Only. Never caches stale live GPS train locations.

### 7.2 Web App Manifest (`manifest.json`)
```json
{
  "name": "NEARIT - Near Indian Track",
  "short_name": "NEARIT",
  "description": "Live GPS Indian Railways Train Radar & Track Telemetry - nearit.in",
  "start_url": "/",
  "scope": "/",
  "display": "standalone",
  "orientation": "portrait-primary",
  "background_color": "#060f1d",
  "theme_color": "#081728",
  "categories": ["travel", "navigation", "utilities"],
  "icons": [
    {
      "src": "assets/icon-192.png",
      "sizes": "192x192",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "assets/icon-512.png",
      "sizes": "512x512",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "assets/logo.svg",
      "sizes": "any",
      "type": "image/svg+xml",
      "purpose": "any"
    }
  ],
  "shortcuts": [
    {
      "name": "Trains Near Me",
      "short_name": "Near Me",
      "description": "Find closest running trains on your track",
      "url": "/?action=near",
      "icons": [{ "src": "assets/icon-192.png", "sizes": "192x192" }]
    },
    {
      "name": "Vande Bharat Express",
      "short_name": "Vande Bharat",
      "description": "Live Vande Bharat fleet radar",
      "url": "/?cat=VNDB",
      "icons": [{ "src": "assets/icon-192.png", "sizes": "192x192" }]
    },
    {
      "name": "Rajdhani Express",
      "short_name": "Rajdhani",
      "description": "Live Rajdhani fleet radar",
      "url": "/?cat=RAJ",
      "icons": [{ "src": "assets/icon-192.png", "sizes": "192x192" }]
    }
  ]
}
```

---

## 8. Deployment, Containerization & Reverse Proxy

### 8.1 Dockerfile (Production Multi-Stage or Ultra-Lean Slim)
```dockerfile
FROM python:3.12-slim

WORKDIR /app

# Ensure unbuffered stdout/stderr logging
ENV PYTHONUNBUFFERED=1
ENV PORT=3000

# Copy application code
COPY . /app

EXPOSE 3000

CMD ["python3", "-u", "server.py"]
```

### 8.2 Docker Compose (`docker-compose.yml`)
```yaml
version: '3.8'

services:
  nearit_radar:
    build: .
    container_name: nearit_radar_app
    restart: always
    ports:
      - "0.0.0.0:3010:3000"
    environment:
      - PORT=3000
      - PYTHONUNBUFFERED=1
    volumes:
      - ./data:/app/data
    networks:
      - nearit_net

networks:
  nearit_net:
    name: nearit_net
    driver: bridge
```

### 8.3 Caddyfile (Zero-Maintenance Automated SSL Reverse Proxy)
```caddy
nearit.in {
    encode gzip zstd
    
    # Reverse proxy to Docker host container port 3010
    reverse_proxy host.docker.internal:3010 {
        header_up Host {host}
        header_up X-Real-IP {remote_host}
        header_up X-Forwarded-For {remote_host}
        header_up X-Forwarded-Proto {scheme}
    }

    # Security Headers
    header {
        Strict-Transport-Security "max-age=31536000; includeSubDomains; preload"
        X-Content-Type-Options "nosniff"
        X-Frame-Options "SAMEORIGIN"
        Referrer-Policy "strict-origin-when-cross-origin"
    }
}
```

---

## 9. Implementation Guide for Claude Code / AI Engineers

When instructing Anthropic Claude Code to build or reconstruct this application from scratch, execute in the following 5 phases:

### Phase 1: Core Assets & Static Infrastructure
1. Generate the brand SVG vectors in `assets/`:
   - `logo-primary.svg` (Dark blue / slate on transparent)
   - `logo-reverse-on-dark.svg` (Luminous white / cyan on transparent)
   - `logo-animated-light.svg` & `logo-animated-dark.svg` (With `@keyframes pulse`)
2. Create standard PWA icons (`favicon.png`, `icon-192.png`, `icon-512.png`, `apple-touch-icon.png`).
3. Create `manifest.json` with standalone display and theme color `#081728`.
4. Create `sw.js` with Network-First navigation and Stale-While-Revalidate static cache.

### Phase 2: Live Telemetry Microservice (`server.py`)
1. Implement `sync_upstream_telemetry()` using Python's standard `urllib.request`.
2. Implement session token handshake against `https://railjournal.in/Railradar.php?action=init_token`.
3. Fetch active telemetry from `https://railjournal.in/api/get_active_trains_location.php?schema=web-v1`.
4. Implement coordinate cleansing, India bounding box filters (`8.0 <= lat <= 36.5`, `68.0 <= lon <= 97.5`), and train category assignment (`VNDB`, `RAJ`, `SHT`, `AMTB`, `SUF`, `PAS`, `SPECIAL`, `EXP`).
5. Build dual in-memory cache: raw JSON bytes + pre-compressed Gzip bytes with `threading.Lock()`.
6. Launch background worker thread syncing every 5 seconds.
7. Implement `ProductionHTTPHandler` handling `/api/live-trains` and `/api/health`.

### Phase 3: Frontend Vector Map & UI (`index.html`)
1. Setup viewport with `viewport-fit=cover` and mobile safe areas.
2. Inject CSS tokens for Light and Dark (`[data-t="dark"]`) glassmorphic themes.
3. Build responsive layout:
   - Fullscreen interactive map container `#map`.
   - Floating header `#top` with brand logo and search input `#sr`.
   - Category filter pills `#pills` with live train counters.
   - Draggable telemetry bottom sheet `#sheet` with speed gauge and route progress.
   - 5-item thumb dock `#nav`.
4. Implement Map Engine:
   - Projection math for Latitude/Longitude to screen pixel SVG/Canvas space.
   - Marker rendering for 2,000+ trains with heading rotation (`transform: rotate(Ndeg)`).
   - Radar beacon animation and selection glow ring.
5. Implement client-side fuzzy search and category switching without UI stutter.
6. Connect `fetch('/api/live-trains')` with 5-second polling interval and smooth marker interpolation.

### Phase 4: Smart Install Modal & UX Polish
1. Build `#install-modal` with auto OS detection (iOS, Android, Desktop).
2. Wire up iOS 3-step graphic guide and Android `beforeinstallprompt` listener.
3. Ensure splash screen `#splash` dismisses automatically upon first telemetry payload or on user tap/click.

### Phase 5: Production Containerization & Deployment
1. Build `Dockerfile` and `docker-compose.yml` with port `0.0.0.0:3010:3000`.
2. Configure Caddy reverse proxy for `nearit.in`.
3. Verify Let's Encrypt SSL and verify `/api/health` returns `healthy` with `active_trains > 1800`.

---

## 10. Verification & Quality Acceptance Checklist

| Test Item | Pass Criteria | Target Metric |
|---|---|---|
| **Healthcheck Endpoint** | `GET /api/health` returns HTTP 200 with `status: healthy` | `last_sync_age_sec < 6.0s` |
| **Active Fleet Count** | Ingests and renders all running trains | `>= 1,800 active trains` |
| **API Latency** | Response time of `/api/live-trains` | `< 10ms` (cached in RAM) |
| **Gzip Compression** | Response header `Content-Encoding: gzip` present | Payload size `< 120 KB` |
| **Map Rendering FPS** | Pan, zoom, and marker animation on mobile devices | Smooth 60 FPS |
| **Search Latency** | Filter trains by number or name | `< 50ms` client-side |
| **Category Filters** | Selecting Vande Bharat or Rajdhani isolates fleet | `0.0s` instant filter |
| **Responsive Design** | Seamless transition between mobile (<700px) and desktop (>=700px) | Zero UI overlaps |
| **PWA Installability** | Lighthouse PWA Audit Score | `>= 95 / 100` |
| **SSL & Security** | HTTPS connection on `https://nearit.in` | Valid Let's Encrypt TLS 1.3 |

---
*Created for NEARIT (`nearit.in`). All specifications engineered for immediate execution with Claude Code and AI agents.*
