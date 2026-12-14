#!/usr/bin/env bash
# 配置编辑器的纯 JVM 回归测试（无需设备）：
#   DocTest   - UxOvpnDoc 的非破坏性读写
#   ApplyTest - UxOvpnMapper 的字段→指令映射
set -e
ROOT=/home/yi/WorkBuddy/2026-11-26-15-36-06
L=$ROOT/vnc-lab
JDK=$ROOT/jdk/bin
OUT=$L/tests/build
rm -rf "$OUT" && mkdir -p "$OUT"
"$JDK/javac" -encoding UTF-8 -d "$OUT" \
  "$L/ai-src/com/termux/app/ux/UxOvpnDoc.java" \
  "$L/ai-src/com/termux/app/ux/UxOvpnMapper.java" \
  "$L/tests/src/com/termux/app/ux/DocTest.java" \
  "$L/tests/src/com/termux/app/ux/ApplyTest.java"
"$JDK/java" -cp "$OUT" com.termux.app.ux.DocTest
"$JDK/java" -cp "$OUT" com.termux.app.ux.ApplyTest
