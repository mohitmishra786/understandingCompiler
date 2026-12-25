#!/bin/sh
# check.sh ANSWER: a C file and a C++ file use the same header.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
cp "$1/tax.h" "$here/tax.c" "$work"
cd "$work"
printf '#include "tax.h"\n#include <cstdio>\nint main() { std::printf("%%d\\n", tax(1000)); }\n' >main.cc
gcc -std=c17 -O2 -Wall -Wextra -Werror -c tax.c
g++ -std=c++20 -O2 -Wall -Wextra -Werror main.cc tax.o -o main
[ "$(./main)" = 190 ]
