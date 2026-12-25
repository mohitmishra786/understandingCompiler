#!/bin/sh
# check.sh ANSWER : the names are right, and one color more stops the build
set -eu
answer=$1
work=$(mktemp -d)
{ cat "$answer/names.c"; cat <<'END'; } > "$work/test.c"
#include <stdio.h>
#include <string.h>
int main(void)
{
    static const char *const want[] = {"red", "green", "blue", "yellow"};
    for (int c = 0; c < COLORS; c++)
        if (strcmp(name_of((enum color)c), want[c])) {
            printf("color %d is called %s\n", c, name_of((enum color)c));
            return 1;
        }
    return 0;
}
END
for cc in gcc clang; do
    $cc -std=c17 -Wall -Wextra -Werror "$work/test.c" -o "$work/test"
    "$work/test"
    sed 's/COLORS *}/PINK, COLORS }/' "$answer/names.c" > "$work/more.c"
    if $cc -std=c17 -c "$work/more.c" -o "$work/more.o" 2> "$work/log"; then
        echo "$cc: a color without a name was accepted"
        exit 1
    fi
done
