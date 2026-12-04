#!/bin/bash
#
# A results page without links makes extract_links say so and exit with 1, so
# a caller or CI sees that nothing was found.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

cp "$FIXTURES/no-results.html" htmldump
output=$( (extract_links PDF pdf pdf) 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[[ "$output" == *"PDF download links weren't extracted"* ]] || fail "no message: $output"
echo PASS
