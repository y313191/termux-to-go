#!/bin/bash
# 带连接重试的 adb 包装（支持 stdin 管道 / push / shell）
#
# 无线调试端口每次开都可能变（见 AGENTS.md 0.2）。连接策略：
#   1) 先用 D 记录的 IP:端口；
#   2) 连不上就退回 mDNS 设备名（不带端口，adb 自己解析，端口变了也认）；
#   3) 都失败才 ADB_UNAVAILABLE（exit 9）。
# 走 mDNS 连上后，会把 mdns 表里的真实 ip:port 回填到 D=，下次直接走快路径。
ADB=/home/yi/WorkBuddy/2026-11-26-15-36-06/android-sdk/platform-tools/adb
D=192.168.10.12:42625
MDNS=adb-aacfcca3-ORn648._adb-tls-connect._tcp
SELF=$(readlink -f "$0")

$ADB start-server >/dev/null 2>&1

ok=0
for i in 1 2 3; do
    $ADB connect "$D" >/dev/null 2>&1
    if $ADB devices 2>/dev/null | grep -q "^$D[[:space:]]*device"; then ok=1; break; fi
    sleep 1
done

if [ $ok -ne 1 ] && $ADB devices 2>/dev/null | grep -q "^$MDNS[[:space:]]*device"; then
    D=$MDNS
    ok=1
    # 回填真实端口（只在拿到形如 1.2.3.4:5678 的值时才写）
    pair=$($ADB mdns services 2>/dev/null | awk -v m="$MDNS" '$0 ~ m {print $3}' | head -1)
    case "$pair" in
        *[0-9].[0-9]*:[0-9]*)
            [ -w "$SELF" ] && sed -i "s|^D=.*|D=$pair|" "$SELF" ;;
    esac
fi

[ $ok -eq 1 ] || { echo ADB_UNAVAILABLE >&2; exit 9; }

exec $ADB -s "$D" "$@"
