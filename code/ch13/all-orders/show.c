/* Print how many of the six orders lead to each result. */
#include <stdio.h>
#include "c/orders.h"

static void show(const char *title, struct result r)
{
    printf("%s\n", title);
    printf("  nobody walks in  %d\n", r.count[0][0]);
    printf("  one walks in     %d\n", r.count[0][1] + r.count[1][0]);
    printf("  both walk in     %d\n", r.count[1][1]);
}

int main(void)
{
    show("go in, then look", as_written());
    show("look, then go in", looked_first());
}
