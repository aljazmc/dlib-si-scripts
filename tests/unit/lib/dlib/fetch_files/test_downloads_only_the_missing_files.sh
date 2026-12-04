#!/bin/bash
#
# fetch_files downloads only the files of the list that are not there yet,
# each under its number, so a second run picks up where the first stopped.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

printf '%s\n' https://www.dlib.si/stream/URN:NBN:SI:DOC-A/1/PDF https://www.dlib.si/stream/URN:NBN:SI:DOC-B/2/PDF https://www.dlib.si/stream/URN:NBN:SI:DOC-C/3/PDF > pdflist
echo kept > PDF.2.pdf
fetch_files PDF pdf pdf > /dev/null 2>&1

[ "$(cat PDF.2.pdf)" = kept ] || fail "PDF.2.pdf was downloaded again"
[ -s PDF.1.pdf ] || fail "PDF.1.pdf is missing"
[ -s PDF.3.pdf ] || fail "PDF.3.pdf is missing"
[ "$(grep -c -- '-O PDF' "$WORK/calls")" -eq 2 ] || fail "calls: $(cat "$WORK/calls")"
grep -q -- "-O PDF.3.pdf https://www.dlib.si/stream/URN:NBN:SI:DOC-C/3/PDF" "$WORK/calls" || fail "PDF.3.pdf came from the wrong link"
echo PASS
