#!/usr/bin/env python3
"""Local preview server for the file browser UI (mock data, no Android).

Usage: python3 mock.py [port]
Then open http://127.0.0.1:8099/  (add ?theme=dark&view=grid to preview variants).
"""
import json
import os
import sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlparse, parse_qs

HERE = os.path.dirname(os.path.abspath(__file__))
HTML = os.path.join(HERE, "index.html")


def item(n, d, s=0, m=1764200000000, t=None, c=None):
    out = {"n": n, "d": d, "s": s, "m": m}
    if t:
        out["t"] = t
    if c is not None:
        out["c"] = c
    return out


DIRS = {
    "/": [
        item("Android", True, c=5), item("DCIM", True, c=42), item("Download", True, c=18),
        item("Movies", True, c=3), item("Music", True, c=11), item("Pictures", True, c=120),
        item("Documents", True, c=0), item("录音", True, c=6),
        item("Termux 备份 2026-11-27.tar.gz", False, 4893217664, 1764205112000, "zip"),
        item("超长文件名字测试_项目资料汇总_v3_final_really_long_name.pdf", False, 8421337, 1764205112000, "doc"),
        item("screenshot-2026-11-27-15-44-31.png", False, 2486332, 1764205112000, "image"),
        item("termux-app-arm64-v8a.apk", False, 46137344, 1764200000000, "apk"),
        item("会议录音.m4a", False, 18345678, 1764100000000, "audio"),
        item("demo.mp4", False, 128334233, 1764100000000, "video"),
        item("notes.txt", False, 2048, 1763000000000, "doc"),
        item("empty.dat", False, 0, 1763000000000, "file"),
    ],
    "/DCIM/": [
        item("Camera", True, c=120), item("Screenshots", True, c=64),
        item("IMG_20261127_154431.jpg", False, 4211337, 1764205112000, "image"),
    ],
}


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *a):
        pass

    def do_GET(self):
        u = urlparse(self.path)
        q = parse_qs(u.query)
        if u.path == "/__ux/list":
            path = q.get("path", ["/"])[0]
            if not path.endswith("/"):
                path += "/"
            body = json.dumps({
                "ok": True, "path": path, "root": "内部存储",
                "free": 82_000_000_000, "total": 244_000_000_000,
                "items": DIRS.get(path, []),
            }, ensure_ascii=False).encode()
            self.send_response(200)
            self.send_header("Content-Type", "application/json; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
            return

        html = open(HTML, encoding="utf-8").read()
        # preview variants without touching the shipped file
        html = html.replace("applyTheme(saved);", "/* preview: theme from markup */")
        theme = q.get("theme", [""])[0]
        view = q.get("view", [""])[0]
        if theme:
            html = html.replace('<html lang="zh-CN">', '<html lang="zh-CN" data-theme="%s">' % theme)
        if view:
            html = html.replace(
                "state.view = localStorage.getItem('ux-view') === 'grid' ? 'grid' : 'list';",
                "state.view = '%s';" % view)
        body = html.encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8099
    print("preview on http://127.0.0.1:%d/" % port)
    HTTPServer(("127.0.0.1", port), Handler).serve_forever()
