#!/usr/bin/env python3
"""签到调度器：把 tasks/ 下的脚本挨个跑一遍，记日志、存结果、失败时通知。

用法：
    python3 run.py              # 跑全部任务
    python3 run.py taobao jd    # 只跑指定任务（文件名去掉 .py）
    python3 run.py --list       # 看有哪些任务、上次结果
    python3 run.py --dry        # 只打印会跑什么，不执行
    python3 run.py --catchup    # 今天还没全部成功才跑（App 启动时调用，补漏）

任务约定（见 tasks/_template.py）：
    - 一个任务 = tasks/<名字>.py，以下划线开头的文件会被跳过
    - 成功打印一行 `OK: 说明`，失败打印 `FAIL: 原因`
    - 没打印也行：退出码 0 视为成功、非 0 视为失败
"""

import glob
import json
import os
import shutil
import subprocess
import sys
import time
from datetime import datetime

ROOT = os.path.dirname(os.path.abspath(__file__))
TASKS = os.path.join(ROOT, "tasks")
LOGS = os.path.join(ROOT, "logs")
STATE = os.path.join(ROOT, "state.json")
TIMEOUT = 180


def now():
    return datetime.now().strftime("%Y-%m-%d %H:%M:%S")


def load_state():
    try:
        with open(STATE, encoding="utf-8") as fh:
            return json.load(fh)
    except Exception:
        return {"tasks": {}}


def save_state(state):
    tmp = STATE + ".tmp"
    with open(tmp, "w", encoding="utf-8") as fh:
        json.dump(state, fh, ensure_ascii=False, indent=2)
    os.replace(tmp, STATE)


def task_files(only):
    if not os.path.isdir(TASKS):
        return []
    out = []
    for path in sorted(glob.glob(os.path.join(TASKS, "*.py"))):
        name = os.path.basename(path)[:-3]
        if name.startswith("_"):
            continue
        if only and name not in only:
            continue
        out.append((name, path))
    return out


def parse_result(rc, out, err):
    """从输出里拿结果。优先认最后一行 OK:/FAIL:，没有就按退出码判断。"""
    for line in reversed([l.strip() for l in out.strip().splitlines() if l.strip()]):
        if line.startswith("OK:"):
            return True, line[3:].strip() or "成功"
        if line.startswith("FAIL:"):
            return False, line[5:].strip() or "失败"
    if rc == 0:
        return True, "完成（无输出）"
    tail = [l.strip() for l in err.strip().splitlines() if l.strip()]
    reason = tail[-1] if tail else "退出码 %d" % rc
    return False, reason[:200]


def notify(title, body):
    """能发系统通知就发，发不了就只留在日志里（不影响任务本身）。"""
    exe = shutil.which("termux-notification")
    if not exe:
        return False
    try:
        subprocess.run([exe, "--title", title, "--content", body, "--id", "signin"],
                       timeout=15, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        return True
    except Exception:
        return False


def main(argv):
    only = []
    dry = False
    catchup = False
    for a in argv[1:]:
        if a == "--list":
            state = load_state()
            files = task_files([])
            if not files:
                print("还没有任务。把脚本放进 tasks/，参考 tasks/_template.py")
                return 0
            for name, _ in files:
                st = state.get("tasks", {}).get(name)
                mark = "-" if not st else ("OK" if st.get("ok") else "FAIL")
                when = st.get("at", "") if st else ""
                print("%-4s %-14s %s  %s" % (mark, name, when, (st or {}).get("msg", "")))
            return 0
        if a == "--dry":
            dry = True
        elif a == "--catchup":
            catchup = True
        elif not a.startswith("-"):
            only.append(a)

    files = task_files(only)
    if not files:
        print("没有匹配的任务")
        return 0

    # 补跑模式：手机重启、后台被杀、某天忘了开 App 时，cron 那一轮就丢了。
    # App 每次启动调用一次 --catchup，只要今天还没全部成功就补上，避免白等一天。
    if catchup:
        today = datetime.now().strftime("%Y-%m-%d")
        st = load_state().get("tasks", {})
        pending = [n for n, _ in files
                   if not (str(st.get(n, {}).get("at", "")).startswith(today)
                           and st.get(n, {}).get("ok"))]
        if not pending:
            print("今天已全部完成，跳过")
            return 0
        only = pending
        files = task_files(only)

    os.makedirs(LOGS, exist_ok=True)
    logpath = os.path.join(LOGS, datetime.now().strftime("%Y-%m-%d") + ".log")
    state = load_state()
    results = []

    with open(logpath, "a", encoding="utf-8") as log:
        log.write("\n=== %s 开始（%d 个任务）===\n" % (now(), len(files)))
        for name, path in files:
            if dry:
                print("[dry] 会跑 %s" % name)
                continue
            t0 = time.time()
            try:
                p = subprocess.run([sys.executable, path], cwd=ROOT, timeout=TIMEOUT,
                                   stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                   universal_newlines=True)
                good, msg = parse_result(p.returncode, p.stdout, p.stderr)
                detail = p.stdout.strip()
            except subprocess.TimeoutExpired:
                good, msg, detail = False, "超时（>%ds）" % TIMEOUT, ""
            ms = int((time.time() - t0) * 1000)
            results.append((name, good, msg, ms))
            state.setdefault("tasks", {})[name] = {
                "ok": good, "msg": msg, "at": now(), "ms": ms,
            }
            log.write("%s [%s] %-14s %6dms  %s\n"
                      % (now(), "ok" if good else "fail", name, ms, msg))
            if detail and not good:
                for line in detail.splitlines()[-6:]:
                    log.write("         | %s\n" % line)
            print("%-14s %s  %s" % (name, "OK  " if good else "FAIL", msg))

        bad = [r for r in results if not r[1]]
        log.write("%s 结束：成功 %d，失败 %d\n"
                  % (now(), len(results) - len(bad), len(bad)))

    if results:
        save_state(state)
    if bad and not dry:
        notify("签到有 %d 个失败" % len(bad),
               " / ".join("%s: %s" % (n, m) for n, _, m, _ in bad)[:400])
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
