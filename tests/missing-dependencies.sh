#!/bin/sh
# Regression test for https://github.com/Bahjat/pre-commit-golang/issues/19
# Hooks must exit non-zero when the tool they wrap is not installed.
set -u
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
printf 'package main\n' > "$TMP/x.go"

fail=0
for script in run-go-fmt-import.sh run-go-gofumpt.sh run-go-imports-reviser.sh run-go-lint.sh run-go-ruleguard.sh run-golangci-lint.sh; do
    PATH=/usr/bin:/bin sh "$ROOT/$script" "$TMP/x.go" > /dev/null 2>&1
    status=$?
    if [ "$status" -eq 0 ]; then
        echo "FAIL: $script exited 0 with its tool missing"
        fail=1
    else
        echo "ok: $script exited $status with its tool missing"
    fi
done
exit $fail
