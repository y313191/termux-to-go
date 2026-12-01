#!/bin/bash
# 带连接重试的 adb 包装（支持 stdin 管道 / push / shell）
ADB=/home/yi/WorkBuddy/2026-11-26-15-36-06/android-sdk/platform-tools/adb
D=192.168.10.11:37063
$ADB start-server >/dev/null 2>&1
ok=0
for i in 1 2 3; do
    $ADB connect "$D" >/dev/null 2>&1
    if $ADB devices 2>/dev/null | grep -q "^$D[[:space:]]*device"; then ok=1; break; fi
    sleep 1
done
[ $ok -eq 1 ] || { echo ADB_UNAVAILABLE >&2; exit 9; }
exec $ADB -s "$D" "$@"
