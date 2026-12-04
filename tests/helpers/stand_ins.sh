# shellcheck shell=bash
#
# Stand-ins for the tests: a wget that never goes online. It answers a search
# with the saved results page (or $DLIB_PAGE), a /PDF or /TEXT link with a
# small file of that kind, and every link listed in $DLIB_HTML_LINKS with the
# web page dlib.si sends instead of a file. Every call goes to $WORK/calls.
#
# source tests/helpers/stand_ins.sh; stand_ins   sets WORK and PATH

FIXTURES=$(cd "$(dirname "${BASH_SOURCE[0]}")/../fixtures/dlib" && pwd)
# shellcheck disable=SC2034 # for the tests that source this
REPO=$(cd "$FIXTURES/../../.." && pwd)

stand_ins() {

    WORK=$(mktemp -d) || exit 1
    # shellcheck disable=SC2064 # WORK is fixed now
    trap "rm -rf '$WORK'" EXIT
    mkdir "$WORK/bin" "$WORK/run"
    : > "$WORK/run/cookies.txt"
    export WORK FIXTURES DLIB_PAGE=${DLIB_PAGE:-$FIXTURES/results.html} DLIB_HTML_LINKS=${DLIB_HTML_LINKS:-}

    cat > "$WORK/bin/wget" <<'WGET'
#!/bin/bash
echo "wget $*" >> "$WORK/calls"
out= urls=()
while [ $# -gt 0 ]; do
    case $1 in
        -O) out=$2; shift 2 ;;
        -w|--load-cookies) shift 2 ;;
        -*) shift ;;
        *) urls+=("$1"); shift ;;
    esac
done
: > "$out"
for url in "${urls[@]}"; do
    if [[ " $DLIB_HTML_LINKS " == *" $url "* ]]; then
        printf '<!doctype html>\n<html><body>Datoteka ni na voljo</body></html>\n' >> "$out"
    elif [[ "$url" == */PDF ]]; then
        printf '%%PDF-1.4\n%% %s\n%%%%EOF\n' "$url" >> "$out"
    elif [[ "$url" == */TEXT ]]; then
        printf 'Besedilo %s\n' "$url" >> "$out"
    else
        cat "$DLIB_PAGE" >> "$out"
    fi
done
WGET
    chmod +x "$WORK/bin/wget"
    PATH="$WORK/bin:$PATH"

}

# fail <message>: end the test as failed
fail() {

    echo "FAIL: $*" >&2
    exit 1

}
