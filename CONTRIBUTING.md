# Contributing to NEARIT — Near Indian Track

Thank you for your interest in contributing to **NEARIT** (`nearit.in`)!

## Local Setup

NEARIT's backend uses only the Python 3.10+ standard library — no `pip install` step is required.

```bash
git clone https://github.com/nearitofficial/nearit-indian-railways-radar.git
cd nearit-indian-railways-radar
cp .env.example .env
python3 server.py
```

Open `http://localhost:3000` in your browser.

## Running Automated Tests

Before opening a pull request, run the test suite and syntax checks:

```bash
python3 -m py_compile server.py
python3 -m unittest discover -s tests -v
```

## Pull Request Guidelines

1. Fork the repository and create a descriptive feature or bugfix branch (`fix/coach-position-layout`, `feat/station-search`).
2. Keep changes focused, clean, and well-tested.
3. Never commit `.env` files, personal API keys, server IP addresses, or credentials.
4. Ensure GitHub Actions CI passes on your pull request.
5. Describe what changed, why, and how you tested it in your PR description.

## Reporting Bugs & Feature Requests

Please open an issue with steps to reproduce, train number (if telemetry-related), browser/device details, and expected vs actual behavior.
