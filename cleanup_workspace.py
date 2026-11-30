#!/usr/bin/env python3
"""Workspace cleanup: remove screenshots / logs / temp build residue, keep source + deps.

Usage:
    python3 cleanup_workspace.py            # dry run, print plan
    python3 cleanup_workspace.py --apply    # actually delete
"""
import glob
import os
import shutil
import sys

ROOT = "/home/yi/WorkBuddy/2026-11-26-15-36-06"
L = os.path.join(ROOT, "vnc-lab")
TB = os.path.join(ROOT, "tmpbuild")

plan = []  # (path, reason)


def add(path, reason):
    if path and os.path.lexists(path):
        plan.append((path, reason))


# ---------- workspace root: screenshots and download/cache dirs ----------
for p in glob.glob(os.path.join(ROOT, "*.png")):
    add(p, "root screenshot")
for name in ("sdkdl", "gradle-home", "home", "outputs", "output",
             "shots", "uptest", ".Trash-0"):
    add(os.path.join(ROOT, name), "root cache / residue")
add(os.path.join(ROOT, "pngtool.py"), "old duplicate of vnc-lab/pngtool.py")

# ---------- vnc-lab: screenshots, logs, UI dumps ----------
for p in glob.glob(os.path.join(L, "*.png")):
    add(p, "verification screenshot")
for p in glob.glob(os.path.join(L, "*.log")):
    add(p, "build / crash log")
for p in glob.glob(os.path.join(L, "*.xml")):
    add(p, "uiautomator dump")
for p in glob.glob(os.path.join(L, "vwin*.txt")):
    add(p, "UI dump text")
add(os.path.join(L, "js-urls.txt"), "scratch notes")

# ---------- vnc-lab: temp build dirs and intermediates ----------
for p in glob.glob(os.path.join(L, "build-??????")):
    add(p, "mktemp build dir")
for name in ("ai-classes", "ai-dex", "ai-dex2", "ai-dex3",
             "ai-smali", "ai-smali2", "ai-smali3", "backup-i18n",
             "tmpcls", "tmpjvm", "tmpwrap", "verify-c2",
             "verify-c2.dex", "libs", "chk"):
    add(os.path.join(L, name), "intermediate / residue")
for p in glob.glob(os.path.join(L, "tmpwrap-??????")):
    add(p, "temp wrap dir")
for p in glob.glob(os.path.join(L, "tmpwrap-??????.apk")):
    add(p, "temp wrap apk")

# ---------- vnc-lab: QEMU era leftovers ----------
for name in ("qemu-fw", "qemu-root", "alpine-disk.qcow2", "alpine-virt.iso",
             "qemu.deb", "qemu-monitor2.sock"):
    add(os.path.join(L, name), "QEMU experiment residue")
for name in ("CopyDiag.java", "CopyDiag2.java"):
    add(os.path.join(L, name), "one-off diagnostic script")

# ---------- vnc-lab: superseded APK builds ----------
for pat in ("termux-clean-*", "termux-filesvc-*", "termux-i18n-*", "termux-yuanbao-*"):
    for p in glob.glob(os.path.join(L, pat)):
        add(p, "superseded APK build")

# ---------- tmpbuild: keep only the two binaries the build script consumes ----------
KEEP_TB = {
    os.path.realpath(os.path.join(TB, "frp", "frp_0.72.0_android_arm64")),
    os.path.realpath(os.path.join(TB, "bore", "arm64")),
}
KEEP_TB_PARENTS = {
    os.path.realpath(os.path.join(TB, "frp")),
    os.path.realpath(os.path.join(TB, "bore")),
}
if os.path.isdir(TB):
    for entry in os.listdir(TB):
        p = os.path.join(TB, entry)
        rp = os.path.realpath(p)
        if rp in KEEP_TB_PARENTS:
            continue
        if rp in KEEP_TB:
            continue
        add(p, "tmpbuild residue")
    for sub in ("frp", "bore"):
        d = os.path.join(TB, sub)
        if not os.path.isdir(d):
            continue
        for entry in os.listdir(d):
            p = os.path.join(d, entry)
            if os.path.realpath(p) in KEEP_TB:
                continue
            add(p, "tmpbuild residue")

# ---------- termux-app: crash log ----------
add(os.path.join(ROOT, "termux-app", "hs_err_pid126.log"), "crash log")

# ---------------------------------------------------------------- report
by_reason = {}
for path, reason in plan:
    by_reason.setdefault(reason, []).append(path)

print("=== CLEANUP PLAN ===")
for reason in sorted(by_reason):
    items = by_reason[reason]
    print("  %-42s %4d item(s)" % (reason, len(items)))
print("  TOTAL: %d paths" % len(plan))

keep = [
    "jdk/", "android-sdk/", "termux-app/", ".workbuddy/",
    "vnc-lab/ai-src/", "vnc-lab/ai-stubs/", "vnc-lab/apk-i18n/",
    "vnc-lab/apktool.jar", "vnc-lab/apktool-framework/",
    "vnc-lab/termux-defaults/", "vnc-lab/webui/",
    "vnc-lab/build-svc.sh", "vnc-lab/fetch_deps.sh",
    "vnc-lab/pngtool.py", "vnc-lab/regrant-a11y.sh",
    "vnc-lab/termux-uxsvc-signed.apk", "vnc-lab/termux-uxsvc-unsigned.apk",
    "vnc-lab/oss/", "vnc-lab/avnc-src/", "vnc-lab/yb-js/",
    "vnc-lab/yuanbao-chat.js", "vnc-lab/yuanbao-home.html",
    "tmpbuild/frp/frp_0.72.0_android_arm64/", "tmpbuild/bore/arm64/",
]
print("\n=== KEEP (core source + deps) ===")
for k in keep:
    print("  " + k)

if "--apply" not in sys.argv:
    print("\n[DRY RUN] nothing deleted. Re-run with --apply to execute.")
    sys.exit(0)

# ---------------------------------------------------------------- delete
print("\n=== DELETING ===")
failed = []
for path, _ in plan:
    try:
        if os.path.islink(path) or os.path.isfile(path):
            os.remove(path)
        elif os.path.isdir(path):
            shutil.rmtree(path)
    except Exception as exc:
        failed.append((path, str(exc)))
print("deleted: %d, failed: %d" % (len(plan) - len(failed), len(failed)))
for path, err in failed:
    print("  FAILED %s : %s" % (path, err))
