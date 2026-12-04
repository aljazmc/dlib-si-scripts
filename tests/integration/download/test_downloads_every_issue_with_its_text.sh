#!/bin/bash
#
# A whole download of a periodical with wget stood in for: every PDF and TEXT
# of the results page, numbered, the working files removed and nothing missing.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

output=$( (download Tim 'https://www.dlib.si/results/?query=Tim') 2>&1)
status=$?

[ "$status" -eq 0 ] || fail "exit code $status: $output"
[ "$(find Tim -type f -printf '%f\n' | sort | tr '\n' ' ')" = "PDF.1.pdf PDF.2.pdf PDF.3.pdf TEXT.1.txt TEXT.2.txt " ] || fail "Tim/ holds: $(ls Tim)"
grep -q 4KJ5NXQ2 Tim/PDF.1.pdf || fail "PDF.1.pdf is not the first issue of the page"
grep -q JX9D2M6R Tim/PDF.3.pdf || fail "PDF.3.pdf is not the third issue of the page"
[[ "$output" == *"0 pdfs are missing."*"0 texts are missing."* ]] || fail "report: $output"
echo PASS
