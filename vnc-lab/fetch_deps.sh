#!/bin/bash
# 自动解析 qemu 缺失的 .so 并从 Kali 镜像下载对应 deb 解压到本地
set -u
cd /home/yi/WorkBuddy/2026-11-26-15-36-06/vnc-lab
MIRROR="https://mirrors.aliyun.com/kali/"
QEMU="qemu-root/usr/bin/qemu-system-x86_64"
LIBDIR="libs/root/usr/lib/x86_64-linux-gnu"
export LD_LIBRARY_PATH="$LIBDIR"

for i in $(seq 1 40); do
  miss=$(LD_LIBRARY_PATH="$LIBDIR" "$QEMU" --version 2>&1 | grep -oE 'lib[^: ]+\.so[0-9.]*' | head -1)
  if [ -z "$miss" ]; then
    echo "OK: qemu 依赖已全部满足（迭代 $i 次）"
    LD_LIBRARY_PATH="$LIBDIR" "$QEMU" --version | head -2
    exit 0
  fi
  echo "[$i] 缺失: $miss"

  # 从 ldconfig 找（可能系统有但不在默认路径）
  if ldconfig -p 2>/dev/null | grep -q "$miss"; then
    echo "  系统在 ldconfig 中, 但未找到文件 — 跳过"
  fi

  # 猜包名: libXXX.so.N -> libXXXN / libXXXNt64
  base=$(echo "$miss" | sed -E 's/^lib//; s/\.so.*$//')
  sonum=$(echo "$miss" | sed -E 's/.*\.so\.?([0-9]+).*/\1/')
  found=""
  for pkg in "lib${base}${sonum}" "lib${base}${sonum}t64" "lib${base}" "lib${base}t64" "lib${base}${sonum}-0"; do
    fn=$(apt-cache show "$pkg" 2>/dev/null | grep '^Filename:' | head -1 | awk '{print $2}')
    if [ -n "$fn" ]; then
      echo "  候选包: $pkg -> $fn"
      debfile="libs/dep-${pkg}.deb"
      [ -f "$debfile" ] || curl -sL --max-time 90 -o "$debfile" "${MIRROR}${fn}"
      sz=$(stat -c%s "$debfile" 2>/dev/null || echo 0)
      if [ "$sz" -gt 1000 ]; then
        dpkg-deb -x "$debfile" libs/root 2>/dev/null
        found="$pkg"
        break
      fi
    fi
  done
  if [ -z "$found" ]; then
    echo "  无法自动找到 $miss 的包, 需手动处理"
    # 列出 all apt candidates containing base
    apt-cache search "$base" 2>/dev/null | head -5
    exit 1
  fi
  # 建立短 soname 链接（如果 deb 里是长版本名）
  for sofile in "$LIBDIR"/${miss}.*; do
    [ -e "$sofile" ] || continue
    [ "$sofile" = "$LIBDIR/$miss" ] && continue
    [ -e "$LIBDIR/$miss" ] || ln -sf "$(basename "$sofile")" "$LIBDIR/$miss"
  done
done
echo "达到最大迭代次数"
exit 1
