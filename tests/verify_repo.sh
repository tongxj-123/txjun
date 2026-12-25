#!/bin/sh
# 校验仓库基础文件与提交历史是否完整，不依赖第三方工具。
set -u

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(git -C "$script_dir" rev-parse --show-toplevel 2>/dev/null) || {
  echo "FAIL: 无法定位 Git 仓库根目录"
  exit 1
}

fail=0
check() {
  if [ "$1" -eq 0 ]; then
    echo "PASS: $2"
  else
    echo "FAIL: $2"
    fail=1
  fi
}

if [ -f "$root/README.md" ]; then
  if grep -q '^# txjun$' "$root/README.md" && grep -q '^txjun1234$' "$root/README.md"; then
    check 0 "README.md 保留原有标题与标识"
  else
    check 1 "README.md 保留原有标题与标识"
  fi
else
  check 1 "README.md 存在"
fi

if [ -s "$root/hello.txt" ]; then
  check 0 "hello.txt 存在且非空"
else
  check 1 "hello.txt 存在且非空"
fi

if git -C "$root" rev-parse --verify HEAD >/dev/null 2>&1; then
  check 0 "Git 提交历史可访问"
else
  check 1 "Git 提交历史可访问"
fi

if [ "$fail" -eq 0 ]; then
  echo "All checks passed."
else
  echo "Some checks failed."
fi
exit "$fail"
