#!/bin/bash
#
# When dlib.si answers with its NAPAKA (error) page, download says to try
# again, removes the page, downloads nothing else and exits with 1.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

export DLIB_PAGE=$FIXTURES/napaka.html
output=$( (download Tim 'https://www.dlib.si/results/?query=Tim') 2>&1)
status=$?

[ "$status" -eq 1 ] || fail "exit code $status, not 1"
[[ "$output" == *"try again after a few moments"* ]] || fail "no message: $output"
[ ! -e Tim/htmldump ] || fail "the error page was kept"
[ "$(wc -l < "$WORK/calls")" -eq 1 ] || fail "wget ran more than once"
echo PASS
