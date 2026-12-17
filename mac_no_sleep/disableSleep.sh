#!/bin/bash
# 禁止系統休眠，並立刻關閉螢幕。程式繼續運行。
#   open  -> sudo pmset -a disablesleep 1 && pmset displaysleepnow
#   close -> sudo pmset -a disablesleep 0
set -euo pipefail

usage() {
  echo "用法: $(basename "$0") open|close" >&2
  echo "  open   禁止休眠並關閉螢幕" >&2
  echo "  close  恢復休眠" >&2
  exit 1
}

case "${1:-}" in
  open)
    sudo pmset -a disablesleep 1
    echo "已禁止休眠。螢幕即將關閉，程式會繼續運行。"
    echo "用完請執行: $(basename "$0") close"
    pmset displaysleepnow
    ;;
  close)
    sudo pmset -a disablesleep 0
    echo "已恢復休眠 (disablesleep 0)"
    ;;
  *)
    usage
    ;;
esac
