#!/bin/bash
#
# A second format other than TEXT and SIBELIUS stops download with a message
# on standard error and exit code 1, before any file is fetched.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

output=$( (download Tim 'https://www.dlib.si/results/?query=Tim' 1 EPUB) 2>&1 > /dev/null)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[ "$output" = "Unknown format: EPUB" ] || fail "stderr was: $output"
[ "$(wc -l < "$WORK/calls")" -eq 1 ] || fail "files were fetched"
echo PASS
