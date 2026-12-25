#include "order.h"

// ANCHOR: jumps
/* How often does the program jump? A step to the next block is free. */
long jumps(const int *order, int blocks, const struct step *s, int steps)
{
    long sum = 0;
    for (int i = 0; i < steps; i++) {
        int at = 0;
        while (order[at] != s[i].from)
            at++;
        if (at + 1 == blocks || order[at + 1] != s[i].to)
            sum += s[i].count;
    }
    return sum;
}
// ANCHOR_END: jumps

static void swap(int *a, int *b)
{
    int old = *a;
    *a = *b;
    *b = old;
}

// ANCHOR: all
/* Try every order of the blocks from position `at` on. */
static void try_all(struct layout now, int at, int blocks,
                    const struct step *s, int steps,
                    struct layout *best)
{
    if (at == blocks) {
        now.jumps = jumps(now.order, blocks, s, steps);
        if (now.jumps < best->jumps)
            *best = now;
    }
    for (int i = at; i < blocks; i++) {
        swap(&now.order[at], &now.order[i]);
        try_all(now, at + 1, blocks, s, steps, best);
        swap(&now.order[at], &now.order[i]);
    }
}
// ANCHOR_END: all

struct layout best_order(int blocks, const struct step *s, int steps)
{
    struct layout now = {{0}, 0};
    for (int i = 0; i < blocks; i++)
        now.order[i] = i;
    now.jumps = jumps(now.order, blocks, s, steps);
    struct layout best = now;
    try_all(now, 1, blocks, s, steps, &best); /* the entry stays in front */
    return best;
}
