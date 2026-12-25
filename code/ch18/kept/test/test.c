#include "check.h"
int sent(int), lent(int);
static int *kept, other_adds;

void keep(int *p)
{
    kept = p;
}

void other(void)
{
    if (kept)
        *kept += other_adds;
}

int main(void)
{
    for (int i = 0; i < 1000; i++) {
        other_adds = i;
        CHECK_SAME(sent(i), 3 * i, i); /* other has changed y in the middle */
        kept = NULL;
        CHECK_SAME(lent(i), 2 * i + 2, i);
    }
    puts("ok");
}
