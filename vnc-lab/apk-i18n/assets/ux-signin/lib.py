#!/usr/bin/env python3
"""签到框架的公共库：账号读取、带重试的请求、结果输出约定。

只用标准库，不依赖 requests —— 手机装 pip 包慢，而且这些站点都是普通 HTTP，
标准库够用。任务脚本 import 本文件即可，不需要装任何东西。
"""

import gzip
import io
import json
import os
import ssl
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zlib

ROOT = os.path.dirname(os.path.abspath(__file__))
ACCOUNTS = os.path.join(ROOT, "accounts")

# 默认伪装成手机浏览器：不少站点的接口对桌面 UA 返回不同结构，甚至有反爬。
DEFAULT_UA = ("Mozilla/5.0 (Linux; Android 13; Redmi Note 8) AppleWebKit/537.36 "
              "(KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36")


def account(name):
    """读取 accounts/<name>.json。

    约定结构（多余的键随便加，脚本自己解释）：
        {"cookie": "a=1; b=2", "headers": {"Referer": "..."}, "extra": {...}}
    """
    path = os.path.join(ACCOUNTS, name + ".json")
    if not os.path.exists(path):
        raise SystemExit("FAIL: 缺少账号文件 accounts/%s.json" % name)
    with open(path, encoding="utf-8") as fh:
        data = json.load(fh)
    if not isinstance(data, dict):
        raise SystemExit("FAIL: accounts/%s.json 不是对象" % name)
    return data


def save_account(name, data):
    """写回账号文件，权限 600。用于 cookie 需要滚动刷新的站点。"""
    os.makedirs(ACCOUNTS, exist_ok=True)
    path = os.path.join(ACCOUNTS, name + ".json")
    tmp = path + ".tmp"
    with open(tmp, "w", encoding="utf-8") as fh:
        json.dump(data, fh, ensure_ascii=False, indent=2)
    os.replace(tmp, path)
    try:
        os.chmod(path, 0o600)
    except OSError:
        pass


def _headers_of(acc, extra=None):
    h = {
        "User-Agent": DEFAULT_UA,
        "Accept": "*/*",
        "Accept-Encoding": "gzip, deflate",
        "Connection": "close",
    }
    if acc:
        if acc.get("cookie"):
            h["Cookie"] = acc["cookie"]
        for k, v in (acc.get("headers") or {}).items():
            h[k] = v
    if extra:
        for k, v in extra.items():
            h[k] = v
    return h


def request(url, method="GET", acc=None, headers=None, data=None, timeout=25,
            retries=2, verify=True):
    """发一次请求，返回 (status, text, resp_headers)。

    失败不抛异常，返回 status=0 并把原因放在 text 里 —— 任务脚本只关心「成功没成功」，
    不该被异常栈淹没。网络抖动会重试 retries 次（指数退避）。
    """
    if isinstance(data, dict):
        data = urllib.parse.urlencode(data).encode()
    elif isinstance(data, str):
        data = data.encode()

    ctx = None
    if not verify:
        ctx = ssl.create_default_context()
        ctx.check_hostname = False
        ctx.verify_mode = ssl.CERT_NONE

    last = (0, "请求未发出", {})
    for attempt in range(retries + 1):
        req = urllib.request.Request(url, data=data, method=method.upper(),
                                     headers=_headers_of(acc, headers))
        try:
            with urllib.request.urlopen(req, timeout=timeout, context=ctx) as resp:
                raw = resp.read()
                enc = (resp.headers.get("Content-Encoding") or "").lower()
                if "gzip" in enc:
                    raw = gzip.decompress(raw)
                elif "deflate" in enc:
                    try:
                        raw = zlib.decompress(raw)
                    except zlib.error:
                        raw = zlib.decompress(raw, -zlib.MAX_WBITS)
                charset = resp.headers.get_content_charset() or "utf-8"
                try:
                    text = raw.decode(charset, "replace")
                except LookupError:
                    text = raw.decode("utf-8", "replace")
                return resp.status, text, dict(resp.headers)
        except urllib.error.HTTPError as e:
            body = ""
            try:
                body = e.read().decode("utf-8", "replace")
            except Exception:
                pass
            # 4xx 重试没意义（cookie 错了再试还是错），5xx 才值得再来一次。
            last = (e.code, body or str(e), dict(e.headers or {}))
            if e.code < 500:
                return last
        except Exception as e:  # 超时、DNS、连接重置
            last = (0, "%s: %s" % (type(e).__name__, e), {})
        if attempt < retries:
            time.sleep(1.5 * (attempt + 1))
    return last


def get(url, **kw):
    return request(url, "GET", **kw)


def post(url, **kw):
    return request(url, "POST", **kw)


def json_of(text):
    """尽力从响应里抠出 JSON（有的接口会在前面加一行 callback 或 BOM）。"""
    if not text:
        return None
    body = text.lstrip("\ufeff \r\n\t")
    try:
        return json.loads(body)
    except Exception:
        pass
    start = min([i for i in (body.find("{"), body.find("[")) if i >= 0] or [-1])
    end = max(body.rfind("}"), body.rfind("]"))
    if start >= 0 and end > start:
        try:
            return json.loads(body[start:end + 1])
        except Exception:
            return None
    return None


def ok(message):
    """任务成功：打印 OK 行并正常退出。runner 认这一行作为结果。"""
    print("OK: %s" % message)
    sys.exit(0)


def fail(message):
    """任务失败：runner 会把这条记成失败并通知。"""
    print("FAIL: %s" % message)
    sys.exit(1)


def main_guard():
    """让任务脚本在没被 runner 调用时也能直接跑（调试用）。"""
    return True
