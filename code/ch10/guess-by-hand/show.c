#include <stdio.h>
#include "c/guess.h"
enum { COUNT = 1200 };

/* Repeat a pattern until there are COUNT jumps. No pattern means random. */
static void show(const char *name, const char *pattern)
{
    static char jumps[COUNT + 1];
    unsigned state = 2463534242u, length = 0;
    while (pattern && pattern[length])
        length++;
    for (int i = 0; i < COUNT; i++) {
        state ^= state << 13, state ^= state >> 17, state ^= state << 5;
        jumps[i] = pattern ? pattern[i % length] : (state >> 16 & 1) ? 'y' : 'n';
    }
    printf("%-26s %6d %8d %8d\n", name, wrong_last(jumps), wrong_counter(jumps), wrong_history(jumps));
}

int main(void)
{
    printf("%d jumps%20s %8s %8s\n", COUNT, "last", "counter", "history");
    show("always", "y");
    show("a loop of 4 rounds", "yyyn");
    show("a loop of 12 rounds", "yyyyyyyyyyyn");
    show("yes and no in turn", "yn");
    show("two yes, two no", "yynn");
    show("random", 0);
}
