#include <stdlib.h>
#include <string.h>

// ANCHOR: span
struct span { int from, to; };

int length(int from, int to)
{
    struct span *s = malloc(sizeof *s);
    if (!s)
        return 0;
    s->from = from;
    s->to = to;
    int result = s->to - s->from;
    free(s);
    return result;
}
// ANCHOR_END: span

// ANCHOR: heap
int distinct_heap(const unsigned char *x, long n)
{
    int found = 0;
    char *seen = calloc(256, 1);
    if (!seen)
        return -1;
    for (long i = 0; i < n; i++)
        seen[x[i]] = 1;
    for (int k = 0; k < 256; k++)
        found += seen[k];
    free(seen);
    return found;
}
// ANCHOR_END: heap

// ANCHOR: stack
int distinct_stack(const unsigned char *x, long n)
{
    int found = 0;
    char seen[256] = {0};
    for (long i = 0; i < n; i++)
        seen[x[i]] = 1;
    for (int k = 0; k < 256; k++)
        found += seen[k];
    return found;
}
// ANCHOR_END: stack
