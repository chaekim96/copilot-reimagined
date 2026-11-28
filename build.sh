#!/bin/sh
# The .html sources have no document skeleton (they are published as Claude artifacts, which add one).
# This wraps them into standalone pages for static hosting:
#   case-study.html -> index.html
#   prototype.html  -> prototype/index.html
set -e
cd "$(dirname "$0")"
wrap() {
  mkdir -p "$(dirname "$2")"
  {
    printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n</head>\n<body style="margin:0">\n'
    cat "$1"
    printf '\n</body>\n</html>\n'
  } > "$2"
}
wrap case-study.html index.html
wrap prototype.html prototype/index.html
# On the static site, point prototype links at the local copy instead of the artifact.
sed -i.bak 's#https://claude.ai/artifact/Eoj97Hxk7QZAahfFyTsYZT#prototype/#g' index.html && rm -f index.html.bak
