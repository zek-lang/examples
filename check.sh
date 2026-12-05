#!/bin/sh
# Kiểm tra cấu trúc, quy tắc vệ sinh và kiểm dịch biên dịch 6 dự án mẫu bằng Zek thuần.
#
# Sử dụng:
#   ./check.sh [--compiler /path/to/zekc] [--std-root /path/to/zek]
set -eu

script_dir="$(cd "$(dirname "$0")" && pwd)"
zekc_bin="${ZEKC_BIN:-}"
std_root="${ZEK_STD_ROOT:-}"
checker_bin="${CHECKER_BIN:-}"

while [ $# -gt 0 ]; do
  case "$1" in
    --compiler)
      [ $# -ge 2 ] || { echo "lỗi: --compiler cần đường dẫn tới zekc" >&2; exit 2; }
      zekc_bin="$2"
      shift 2
      ;;
    --std-root)
      [ $# -ge 2 ] || { echo "lỗi: --std-root cần đường dẫn thư mục gốc chứa std/" >&2; exit 2; }
      std_root="$2"
      shift 2
      ;;
    -h|--help)
      sed -n '2,6p' "$0"
      exit 0
      ;;
    *)
      echo "lỗi: tùy chọn không hợp lệ: $1" >&2
      exit 2
      ;;
  esac
done

if [ -z "$zekc_bin" ]; then
  if command -v zekc >/dev/null 2>&1; then
    zekc_bin="$(command -v zekc)"
  elif [ -x "$script_dir/../zek/build/zekc" ]; then
    zekc_bin="$script_dir/../zek/build/zekc"
  elif [ -x "$script_dir/../zek/build/zekc_cli" ]; then
    zekc_bin="$script_dir/../zek/build/zekc_cli"
  fi
fi

if [ -z "$std_root" ] && [ -d "$script_dir/../zek/std" ]; then
  std_root="$(cd "$script_dir/../zek" && pwd)"
fi

tool_dir="${ZEK_TOOL_DIR:-}"
if [ -z "$tool_dir" ] && [ -n "$zekc_bin" ]; then
  tool_dir="$(cd "$(dirname "$zekc_bin")" && pwd)"
fi

tmp_bin=""
cleanup() {
  if [ -n "$tmp_bin" ] && [ -f "$tmp_bin" ]; then
    rm -f "$tmp_bin"
  fi
}
trap cleanup EXIT INT TERM

if [ -z "$checker_bin" ] || [ ! -x "$checker_bin" ]; then
  if [ -z "$zekc_bin" ] || [ ! -x "$zekc_bin" ]; then
    echo "lỗi: không tìm thấy trình biên dịch zekc (đặt ZEKC_BIN, truyền --compiler hoặc dựng ../zek/build/zekc)" >&2
    exit 1
  fi
  tmp_bin="$(mktemp "${TMPDIR:-/tmp}/zek-check-examples.XXXXXX")"
  ZEK_CMD=build \
  ZEK_SELF="$zekc_bin" \
  ZEK_SINGLE=0 \
  ZEK_MODULE_ROOT="$script_dir" \
  ZEK_ENTRY="tools/check_examples.zek" \
  ZEK_BUFFER_BUDGET=67108864 \
  ZEK_OUT="$tmp_bin" \
  "$zekc_bin" < /dev/null
  checker_bin="$tmp_bin"
fi

ZEK_EXAMPLES_ROOT="$script_dir" \
ZEKC_BIN="$zekc_bin" \
ZEK_STD_ROOT="$std_root" \
ZEK_TOOL_DIR="$tool_dir" \
"$checker_bin" < /dev/null
