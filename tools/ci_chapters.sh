#!/bin/sh
# Print the chapters to test as a JSON list: those that changed since commit
# $1, or all of them when $1 is empty, something shared changed, or no
# chapter has changed.
set -eu
all=$(ls -d code/ch[0-9][0-9] | sed 's/.*ch//')
changed=$all
if [ -n "${1:-}" ] && git cat-file -e "$1^{commit}" 2>/dev/null; then
    files=$(git diff --name-only "$1"...HEAD)
    if ! echo "$files" | grep -qE '^(code/(common|tools|docker)/|\.github/)'; then
        some=$(echo "$files" | sed -nE 's#^code/ch([0-9]+)/.*#\1#p' | sort -u)
        changed=${some:-$all}
    fi
fi
echo "$changed" | awk 'NF {printf "%s\"%s\"", (n++ ? "," : "["), $1} END {print "]"}'
