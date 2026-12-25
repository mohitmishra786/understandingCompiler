#!/bin/sh
# All programs start, and the generated one makes one call.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cd "$work"
awk -v n=50 -f "$here/make.awk"
gcc -O1 -Wall -Wextra -fPIC -shared many.c -o libmany.so
gcc -O1 -Wall -Wextra calls.c -L. -lmany -Wl,-rpath,"$PWD" -o calls
./calls
gcc -Wall -Wextra -Werror "$here/empty.c" -static -o static && ./static
echo ok
