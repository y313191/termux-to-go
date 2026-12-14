#!/bin/bash
# 重新授权无障碍服务（重装 APK 后 MIUI 会解绑）。
#
# 为什么不能只 `settings put secure enabled_accessibility_services`：那样只改设置值，
# 系统不会真正绑定服务，dumpsys 里 Bound services 仍是空的。
# 必须走系统 UI：无障碍列表 -> Termux 自动化服务 -> 打开开关 -> 风险对话框「允许」。
#
# 坐标基于 Redmi Note 8（1080×2340）；换设备先截图核对再改。
#
# !! 12-03 实测：本机是 1080×2248，下面这组固定坐标已失效——会点进「移动数据和 WLAN」
#    并空点，settings 值仍是 null。正确做法（已手工验证可行）：
#    1) am force-stop com.android.settings && am start -a android.settings.ACCESSIBILITY_SETTINGS
#    2) uiautomator dump 找「Termux 自动化服务」条目坐标 → input tap 进详情
#    3) dump 找 Switch 坐标（本机 [838,311][981,443]）→ tap 打开
#    4) 风险对话框点「允许」（本机 [71,1526][1009,1680]）
set -u
ROOT=/home/yi/WorkBuddy/2026-11-26-15-36-06
A=$ROOT/vnc-lab/tmp/adbp.sh

$A shell 'am force-stop com.termux' >/dev/null 2>&1
sleep 1
$A shell 'am start -a android.settings.ACCESSIBILITY_SETTINGS' >/dev/null 2>&1
sleep 3
$A shell 'input tap 540 755'     # 列表里的「Termux 自动化服务」
sleep 3
$A shell 'input tap 909 375'     # 启用开关
sleep 3
$A shell 'input tap 540 1585'    # 风险对话框「允许」
sleep 3

echo "=== 绑定状态 ==="
$A shell 'settings get secure enabled_accessibility_services'
$A shell 'dumpsys accessibility | grep -A1 "Bound services" | head -2'
