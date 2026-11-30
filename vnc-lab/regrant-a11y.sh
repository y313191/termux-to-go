#!/bin/bash
# 重新授权无障碍服务并打开 Termux Shell 界面。
#
# MIUI 上重装 APK 会清掉无障碍授权，且直接用 `settings put secure
# enabled_accessibility_services` 只会改设置值、不会真正连接服务，
# 所以必须走系统 UI 走完整的绑定流程：
#   无障碍设置页 -> Termux 自动点击器 -> 打开总开关 -> 勾选风险确认 -> 确定
A=/home/yi/WorkBuddy/2026-11-26-15-36-06/android-sdk/platform-tools/adb
D=192.168.10.12:39739

$A -s $D shell am force-stop com.termux
sleep 2
$A -s $D shell am start -n com.termux/.app.ux.UxShellActivity >/dev/null 2>&1
sleep 5

$A -s $D shell am start -a android.settings.ACCESSIBILITY_SETTINGS >/dev/null 2>&1
sleep 4
$A -s $D shell input tap 285 688      # Termux 自动点击器
sleep 3
$A -s $D shell input tap 900 500      # 总开关
sleep 3

# 勾选"我已知晓可能存在的风险"，否则「确定」按钮点不动
$A -s $D shell input tap 110 1996
sleep 1
$A -s $D shell input tap 780 2209     # 确定
sleep 4

echo "=== 服务绑定状态 ==="
$A -s $D shell dumpsys accessibility 2>/dev/null | grep -A2 "Bound services" | head -3
