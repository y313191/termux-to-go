#!/data/data/com.termux/files/usr/bin/bash
# 一次性配置：目录、权限、定时任务、crond 常驻。可重复执行（幂等）。
# 用法：  bash setup.sh                → 每天 08:10
#         bash setup.sh "30 7 * * *"    → 自定义时间（标准 crontab 五段）
set -e

export PREFIX=/data/data/com.termux/files/usr
export HOME=/data/data/com.termux/files/home
export PATH=$PREFIX/bin:$PATH
S=$HOME/.signin
WHEN=${1:-"10 8 * * *"}

mkdir -p "$S/tasks" "$S/logs" "$S/accounts"
chmod 700 "$S/accounts"
find "$S/accounts" -name '*.json' -exec chmod 600 {} \; 2>/dev/null || true

# 界面（工具页 → 自动签到）读这个文件显示/修改定时：crontab 落在 $PREFIX/var/spool 里，
# App 进程读不到，也不该去读，所以表达式另存一份纯文本。
echo "$WHEN" > "$S/schedule"

TMP=$(mktemp)
{
  echo "# 签到：每天定时跑一遍全部任务（改时间重跑 setup.sh 即可）"
  echo "$WHEN cd $S && $PREFIX/bin/python3 run.py >> $S/logs/cron.log 2>&1"
} > "$TMP"
crontab "$TMP"
rm -f "$TMP"

# crond 常驻：已经在跑就不重复起。-P = 继承当前 PATH（cronie 没有 -b，默认就后台）
if ! pgrep -x crond >/dev/null 2>&1; then
  crond -P
fi

# 别让系统在任务执行时把进程冻住（对省电有一点点影响，可接受）
termux-wake-lock 2>/dev/null || true

echo "--- 配置完成 ---"
echo "定时：$(crontab -l | grep -v '^#')"
echo "crond 进程：$(pgrep -x crond | tr '\n' ' ')"
echo "任务：$(ls "$S/tasks" | grep -v '^_' | tr '\n' ' ')"
