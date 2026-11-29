#!/bin/sh
set -eu

if ! command -v clang-format >/dev/null 2>&1; then
    echo "not found clang-format"
    exit 1
fi

find arch/ kernel/ include/ \
    -type f \( -name "*.c" -o -name "*.h" \) \
    -exec clang-format -i {} +

echo "All files have been formatted!"