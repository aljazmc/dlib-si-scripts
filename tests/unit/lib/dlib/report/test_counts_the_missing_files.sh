#!/bin/bash
#
# report says how many files of the list are not downloaded.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

printf '%s\n' a b c d > pdflist
touch PDF.1.pdf PDF.3.pdf

[ "$(report PDF pdf)" = "2 pdfs are missing." ] || fail "it said: $(report PDF pdf)"
echo PASS
