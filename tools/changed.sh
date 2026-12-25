#!/bin/sh
# Copy the files that a script has changed or added in this checkout, and
# fail when there are any.
# Usage: tools/changed.sh DIRECTORY
set -eu
mkdir -p "$1"
list=$(git -c core.autocrlf=false ls-files --modified --others --exclude-standard -- code)
[ -n "$list" ] || exit 0
echo "$list" | while read -r file; do
    if [ -f "$file" ]; then mkdir -p "$1/$(dirname "$file")" && cp "$file" "$1/$file"; fi
done
git diff -- code | head -150
echo "These files differ from what is committed:"
echo "$list"
exit 1
