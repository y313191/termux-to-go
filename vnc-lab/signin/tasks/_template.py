#!/usr/bin/env python3
"""任务模板 —— 复制成 tasks/<名字>.py 再改，以下划线开头的文件不会被 runner 执行。

写一个签到任务只需要四步：

1) 抓包拿到接口（方法 / URL / 请求体 / 必要的 header），见 README 的「怎么抓包」。
2) 把登录态存进 accounts/<名字>.json，不要写死在代码里：
       {"cookie": "a=1; b=2", "headers": {"Referer": "https://..."}}
   手机上看不到 cookie 的话，用浏览器登录网页版复制，或用抓包工具复制请求头。
3) 把接口抄到下面，改掉 URL、方法、参数。
4) 定「怎么算成功」：看返回的 JSON 里哪个字段变了（签到前后各发一次对比最稳）。

跑一次：  python3 run.py <名字>
看日志：  tail -n 30 logs/$(date +%F).log
"""

import os
import sys

# 让任务能 import 到上一层的 lib.py（runner 里 cwd 是 ~/.signin，直接跑也行）
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import lib  # noqa: E402


NAME = "example"


def main():
    try:
        acc = lib.account(NAME)
    except SystemExit as e:
        lib.fail(str(e).replace("FAIL: ", ""))

    status, text, headers = lib.get("https://example.com/api/signin", acc=acc)

    # 网络层失败
    if status == 0:
        lib.fail("网络错误 %s" % text)

    data = lib.json_of(text)
    if data is None:
        lib.fail("返回不是 JSON（HTTP %d）：%s" % (status, text[:120].replace("\n", " ")))

    # ---- 下面是站点相关的判定，改这里 ----
    # 常见几种：code/errno/ret 为 0 或 200 表示成功；msg 里含"已签到"也算成功。
    code = data.get("code", data.get("errno", data.get("ret")))
    msg = str(data.get("msg") or data.get("message") or "")
    if code in (0, 200, "0", "200"):
        lib.ok("签到成功 %s" % msg)
    if "已签到" in msg or "已经签到" in msg:
        # 重复执行不算失败，否则每天第二次跑就会报错
        lib.ok("今天已经签过了：%s" % msg)
    if status == 401 or code in (401, -1):
        lib.fail("登录态失效，需要更新 accounts/%s.json 里的 cookie" % NAME)
    lib.fail("未识别的结果（HTTP %d）：%s" % (status, str(data)[:160]))


if __name__ == "__main__":
    main()
