#!/usr/bin/env python3
"""自检任务：不依赖任何账号，用来确认「python + 网络 + 框架」这条链是通的。

跑通它再写真实任务，出问题时就只需要怀疑「接口/登录态」，不用怀疑框架。
"""

import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import lib  # noqa: E402


def main():
    status, text, _ = lib.get("https://www.baidu.com", timeout=15, retries=1)
    if status == 0:
        lib.fail("网络不通：%s" % text)
    if status != 200:
        lib.fail("HTTP %d（网络通但站点异常）" % status)
    if "百度" not in text and "baidu" not in text.lower():
        lib.fail("返回内容异常（长度 %d）" % len(text))
    lib.ok("网络与框架正常，返回 %d 字节" % len(text))


if __name__ == "__main__":
    main()
