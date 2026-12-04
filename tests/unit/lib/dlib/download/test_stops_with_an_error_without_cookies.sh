#!/bin/bash
#
# Without cookies.txt, download asks for it, creates nothing, never calls wget
# and exits with 1.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

rm cookies.txt
output=$( (download Tim 'https://www.dlib.si/results/?query=Tim') 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[[ "$output" == *"Please extract the 'cookies.txt'"* ]] || fail "no message: $output"
[ -z "$(ls -A)" ] || fail "it created: $(ls -A)"
[ ! -e "$WORK/calls" ] || fail "wget ran"
echo PASS
