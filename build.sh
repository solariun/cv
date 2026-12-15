#!/bin/sh
# Builds every CV version: <version>/cv.html -> pdf/Gustavo_Campos_CV_<version>.pdf,
# with assets/reference_letter.pdf appended as the last page,
# unless the version folder holds a .no-reference file.
# Usage: ./build.sh [version...]   (default: every folder that has a cv.html)
set -e
cd "$(dirname "$0")"
BROWSER="/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"
[ -x "$BROWSER" ] || BROWSER="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[ $# -gt 0 ] || set -- $(ls -d */cv.html | sed 's|/cv.html||')
TMP="$(mktemp -d)"
mkdir -p pdf
for v in "$@"; do
  "$BROWSER" --headless=new --disable-gpu --no-pdf-header-footer \
    --user-data-dir="$TMP/profile" --print-to-pdf="$TMP/$v.pdf" "file://$PWD/$v/cv.html" >/dev/null 2>&1
  if [ -e "$v/.no-reference" ]; then
    swift tools/merge.swift "$TMP/$v.pdf" "pdf/Gustavo_Campos_CV_$v.pdf"
  else
    swift tools/merge.swift "$TMP/$v.pdf" "pdf/Gustavo_Campos_CV_$v.pdf" assets/reference_letter.pdf
  fi
done
rm -rf "$TMP"
