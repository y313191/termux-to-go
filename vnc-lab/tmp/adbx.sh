#!/bin/bash
# Robust adb wrapper: the sandbox recycles the adb server between shell invocations,
# so every call re-establishes the connection before running the real command.
ADB=/home/yi/WorkBuddy/2026-11-26-15-36-06/android-sdk/platform-tools/adb
D=192.168.10.11:37063

$ADB start-server >/dev/null 2>&1

ok=0
for i in 1 2 3 4 5 6; do
    $ADB connect "$D" >/dev/null 2>&1
    for j in 1 2 3; do
        if $ADB devices 2>/dev/null | grep -q "^$D[[:space:]]*device"; then
            ok=1
            break
        fi
        sleep 1
    done
    [ $ok -eq 1 ] && break
    sleep 2
done

if [ $ok -ne 1 ]; then
    echo "ADB_UNAVAILABLE" >&2
    exit 9
fi

exec $ADB -s "$D" "$@"
