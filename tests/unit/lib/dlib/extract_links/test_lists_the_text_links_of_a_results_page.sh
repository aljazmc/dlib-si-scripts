#!/bin/bash
#
# extract_links finds the TEXT links, which only some issues have, and none of
# the PDF links.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

cp "$FIXTURES/results.html" htmldump
extract_links TEXT txt text > /dev/null || fail "extract_links stopped"

expected="https://www.dlib.si/stream/URN:NBN:SI:DOC-4KJ5NXQ2/7c1e2d3f-4a5b-6c7d-8e9f-0a1b2c3d4e5f/TEXT
https://www.dlib.si/stream/URN:NBN:SI:DOC-8PQW3ZTL/2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e/TEXT"
[ "$(cat textlist)" = "$expected" ] || fail "textlist is:
$(cat textlist)"
echo PASS
