#!/bin/bash
#
# dlib.si sends a web page for a file it won't give. download removes it,
# however its doctype is written, so the next run fetches it again, and counts
# it as missing.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

export DLIB_HTML_LINKS=https://www.dlib.si/stream/URN:NBN:SI:DOC-8PQW3ZTL/1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d/PDF
output=$( (download Tim 'https://www.dlib.si/results/?query=Tim') 2>&1)

[ ! -e Tim/PDF.2.pdf ] || fail "the web page sent for PDF.2.pdf was kept"
[ -e Tim/PDF.1.pdf ] || fail "the real PDF.1.pdf was removed"
[ -e Tim/PDF.3.pdf ] || fail "the real PDF.3.pdf was removed"
[[ "$output" == *"1 pdfs are missing."* ]] || fail "report: $output"
echo PASS
