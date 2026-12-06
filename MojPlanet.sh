#!/bin/bash
#
# Downloads Uprava from dlib.si into Uprava/, see README.md

# shellcheck source=lib/dlib.sh
source "$(dirname "$0")/lib/dlib.sh"

download "Moj Planet" \
  "https://www.dlib.si/results/?=&query=%27rele%253dMoj%2bplanet%27&pageSize=100&sortDir=ASC&sort=date"
