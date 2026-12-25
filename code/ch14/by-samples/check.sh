#!/bin/sh
# Turn four samples into a profile, and let Clang read it.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cat >"$work/samples" <<'S'
     401200 field_length
  field.c:9
     401204 field_length
  field.c:9
     401300 main
  train.c:12
     401210 field_length
  field.c:14
S
awk -v name=field_length -v first=5 -f "$here/lines.awk" "$work/samples" >"$work/field.prof"
printf 'field_length:3:0\n 4: 2\n 9: 1\n' | cmp - "$work/field.prof"
clang -O2 -gline-tables-only -fprofile-sample-use="$work/field.prof" -c "$here/../field/c/field.c" -o "$work/field.o"
echo ok
