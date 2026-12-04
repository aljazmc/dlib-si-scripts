#!/bin/bash
#
# extract_links finds the PDF link of every issue on a saved results page of
# dlib.si, so a change of the site shows up here as a failing test.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

cp "$FIXTURES/results.html" htmldump
extract_links PDF pdf pdf > /dev/null || fail "extract_links stopped"

expected="https://www.dlib.si/stream/URN:NBN:SI:DOC-4KJ5NXQ2/0b3f6c8e-1d2a-4f5b-9c7e-2a1b3c4d5e6f/PDF
https://www.dlib.si/stream/URN:NBN:SI:DOC-8PQW3ZTL/1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d/PDF
https://www.dlib.si/stream/URN:NBN:SI:DOC-JX9D2M6R/3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f/PDF"
[ "$(cat pdflist)" = "$expected" ] || fail "pdflist is:
$(cat pdflist)"
echo PASS
