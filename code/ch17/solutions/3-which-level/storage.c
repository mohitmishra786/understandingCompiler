#include <stdio.h>
static int full;

static int level(void) /* how full is the storage, in percent? */
{
    return full;
}

void store(int boxes)
{
    full = boxes;
    if (level() > 90)
        puts("nearly full");
}
