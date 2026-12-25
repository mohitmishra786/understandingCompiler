#include <stdio.h>
static int full;

int level(void) /* how full is the storage, in percent? */
{
    return full;
}

void store(int boxes)
{
    full = boxes;
    if (level() > 90)
        puts("nearly full");
}
