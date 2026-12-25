#!/bin/sh
# The new program prints the same sum.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$here"/parcels.c "$here"/again.sh "$work"
cd "$work"
sh again.sh | tail -2 | uniq | wc -l | grep -qx ' *1'
echo ok
