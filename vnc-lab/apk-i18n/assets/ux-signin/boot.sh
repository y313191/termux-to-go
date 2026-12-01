#!/data/data/com.termux/files/usr/bin/bash
# App 启动时调一次（后台、很快返回）：确保 crond 活着，并把今天漏掉的签到补上。
# 手机重启或进程被杀后，cron 那一轮会丢；靠这个 + --catchup 兜住。
# 手动执行也行： bash ~/.signin/boot.sh

export PREFIX=/data/data/com.termux/files/usr
export HOME=/data/data/com.termux/files/home
export PATH=$PREFIX/bin:$PATH
S=$HOME/.signin

[ -d "$S" ] || exit 0
mkdir -p "$S/logs"

# cron 守护进程：没在跑就起一个
if ! pgrep -x crond >/dev/null 2>&1; then
  crond -P >/dev/null 2>&1 || true
fi

# 防止执行时被系统冻结
termux-wake-lock >/dev/null 2>&1 || true

# 今天还没全部成功就补跑一次（已有成功记录的会被 --catchup 跳过）
cd "$S" || exit 0
$PREFIX/bin/python3 run.py --catchup >> "$S/logs/boot.log" 2>&1
