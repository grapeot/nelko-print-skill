#!/bin/sh
set -eu

root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
case_dir=$(mktemp -d)
trap 'rm -r "$case_dir"' EXIT
swift "$root/tests/Fixtures.swift" "$case_dir"
swiftc "$root/src/Preflight.swift" -o "$case_dir/preflight"
printf '%s\n' 'not a PDF' > "$case_dir/invalid.pdf"

check() {
    expected_status=$1
    expected_text=$2
    shift 2
    actual_status=0
    response=$("$case_dir/preflight" "$@" 2>&1) || actual_status=$?
    if [ "$actual_status" != "$expected_status" ] || ! printf '%s\n' "$response" | grep -Fq -- "$expected_text"; then
        printf 'Expected exit %s with message containing %s, got exit %s and %s\n' \
            "$expected_status" "$expected_text" "$actual_status" "$response" >&2
        exit 1
    fi
}

check 0 "4x6 in" "$case_dir/fixture 4x6.pdf"
check 0 "100x150 mm" "$case_dir/metric.PDF"
check 1 "portrait" "$case_dir/landscape.pdf"
check 1 "portrait" "$case_dir/rotated.pdf"
check 1 "uncropped" "$case_dir/cropped.pdf"
check 1 "exactly one page" "$case_dir/two-pages.pdf"
check 1 "portrait" "$case_dir/letter.pdf"
check 1 "unencrypted" "$case_dir/encrypted.pdf"
check 1 "Cannot open" "$case_dir/invalid.pdf"
check 1 "Cannot open" "$case_dir"
check 1 "Cannot open" "$case_dir/missing.pdf"
check 2 "Usage:"
check 0 "Usage:" --help
(cd "$case_dir" && "$root/scripts/preflight" "fixture 4x6.pdf")
printf '%s\n' 'Preflight checks passed.'
