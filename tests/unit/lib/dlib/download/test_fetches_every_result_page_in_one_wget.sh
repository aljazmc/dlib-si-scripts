#!/bin/bash
#
# With N result pages, download fetches <url>1 to <url>N in one wget into a
# fresh htmldump, so wget waits between them and keeps them in order.

# shellcheck source=tests/helpers/stand_ins.sh
source "$(dirname "$0")/../../../../helpers/stand_ins.sh"
# shellcheck source=lib/dlib.sh
source "$REPO/lib/dlib.sh"
stand_ins
cd "$WORK/run" || exit 1

(download Tim 'https://www.dlib.si/results/?query=Tim&page=' 3) > /dev/null 2>&1

first=$(head -n 1 "$WORK/calls")
expected="wget --load-cookies ../cookies.txt -w 7 -O htmldump https://www.dlib.si/results/?query=Tim&page=1 https://www.dlib.si/results/?query=Tim&page=2 https://www.dlib.si/results/?query=Tim&page=3"
[ "$first" = "$expected" ] || fail "the first call was: $first"
echo PASS
