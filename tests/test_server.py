"""Automated unit and HTTP smoke tests for NEARIT (Near Indian Track)."""

import gzip
import http.server
import json
import os
import pathlib
import threading
import unittest
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent


class TestStaticAssetsAndConfig(unittest.TestCase):
    """Validate repository data integrity, PWA metadata, and secret hygiene."""

    def test_manifest_json_valid(self):
        manifest_path = ROOT / "manifest.json"
        self.assertTrue(manifest_path.exists(), "manifest.json must exist")
        data = json.loads(manifest_path.read_text(encoding="utf-8"))
        self.assertEqual(data["short_name"], "NEARIT")
        self.assertEqual(data["start_url"], "/")
        self.assertGreaterEqual(len(data.get("icons", [])), 1)

    def test_data_json_files_parse_cleanly(self):
        data_dir = ROOT / "data"
        json_files = sorted(data_dir.glob("*.json"))
        self.assertGreaterEqual(len(json_files), 5)
        for path in json_files:
            with self.subTest(file=path.name):
                parsed = json.loads(path.read_text(encoding="utf-8"))
                self.assertIsNotNone(parsed)

    def test_no_hardcoded_api_key_in_server_or_compose(self):
        import re

        server_text = (ROOT / "server.py").read_text(encoding="utf-8")
        compose_text = (ROOT / "docker-compose.yml").read_text(encoding="utf-8")
        self.assertIsNone(
            re.search(r'RAILRADAR_API_KEY",\s*"[^"]+"', server_text),
            "server.py must not define a non-empty default RAILRADAR_API_KEY",
        )
        self.assertIsNone(
            re.search(r"RAILRADAR_API_KEY=[A-Za-z0-9_-]{8,}", compose_text),
            "docker-compose.yml must not hardcode RAILRADAR_API_KEY",
        )
        self.assertIn('os.environ.get("RAILRADAR_API_KEY", "")', server_text)


class TestNearitHTTPServer(unittest.TestCase):
    """Spin up ProductionHTTPHandler on an ephemeral localhost port and test core routes."""

    @classmethod
    def setUpClass(cls):
        import sys

        if str(ROOT) not in sys.path:
            sys.path.insert(0, str(ROOT))
        import server  # noqa: E402

        cls.server_module = server
        cls.httpd = http.server.ThreadingHTTPServer(
            ("127.0.0.1", 0), server.ProductionHTTPHandler
        )
        cls.port = cls.httpd.server_address[1]
        cls.thread = threading.Thread(target=cls.httpd.serve_forever, daemon=True)
        cls.thread.start()

    @classmethod
    def tearDownClass(cls):
        cls.httpd.shutdown()
        cls.httpd.server_close()

    def _get(self, path, headers=None):
        req = urllib.request.Request(
            f"http://127.0.0.1:{self.port}{path}",
            headers=headers or {},
        )
        with urllib.request.urlopen(req, timeout=5) as resp:
            return resp.status, dict(resp.headers), resp.read()

    def test_train_databases_loaded(self):
        self.assertGreater(len(self.server_module.TRAIN_NAMES_DB), 100)

    def test_health_endpoint(self):
        status, headers, body = self._get("/api/health")
        self.assertEqual(status, 200)
        payload = json.loads(body.decode("utf-8"))
        self.assertIn("status", payload)

    def test_homepage_html_and_gzip(self):
        status, headers, body = self._get("/", headers={"Accept-Encoding": "gzip"})
        self.assertEqual(status, 200)
        self.assertEqual(headers.get("Content-Encoding"), "gzip")
        html = gzip.decompress(body).decode("utf-8")
        self.assertIn("NEARIT", html)
        self.assertIn("https://nearit.in/", html)

    def test_search_endpoint_returns_matching_train(self):
        status, _, body = self._get("/api/search?q=12919")
        self.assertEqual(status, 200)
        payload = json.loads(body.decode("utf-8"))
        self.assertTrue(payload.get("success"))
        self.assertIsInstance(payload.get("data"), list)
        self.assertGreaterEqual(len(payload["data"]), 1)

    def test_static_seo_and_pwa_endpoints(self):
        for route in ("/manifest.json", "/robots.txt", "/sitemap.xml", "/sw.js"):
            with self.subTest(route=route):
                status, _, body = self._get(route)
                self.assertEqual(status, 200)
                self.assertGreater(len(body), 20)


if __name__ == "__main__":
    unittest.main()
