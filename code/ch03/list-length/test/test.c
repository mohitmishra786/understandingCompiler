#include "check.h"
struct node { int value; struct node *next; };
long list_length(const struct node *), list_length_zig(const struct node *);

int main(void)
{
    static struct node nodes[1000];
    for (int n = 0; n <= 1000; n++) {
        if (n > 0)
            nodes[n - 1].next = n > 1 ? &nodes[n - 2] : 0;
        const struct node *first = n ? &nodes[n - 1] : 0;
        CHECK_SAME(list_length(first), n, n);
        CHECK_SAME(list_length_zig(first), n, n);
    }
    puts("ok");
}
