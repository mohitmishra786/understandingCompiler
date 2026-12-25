/* Each step joins the end of one chain to the start of another one. If the last block of
 * the chain of `to` is `from`, the two are the same chain, and it would become a circle. */
struct step { int from, to; long count; };

static int last_of(const int *next, int block)
{
    while (next[block] >= 0)
        block = next[block];
    return block;
}

static int has_front(const int *next, int blocks, int block)
{
    for (int i = 0; i < blocks; i++)
        if (next[i] == block)
            return 1;
    return 0;
}

void chain(int *next, int blocks, const struct step *steps, int n)
{
    for (int i = 0; i < blocks; i++)
        next[i] = -1;
    for (int i = 0; i < n; i++) {
        int from = steps[i].from, to = steps[i].to;
        if (next[from] < 0 && !has_front(next, blocks, to) && last_of(next, to) != from)
            next[from] = to;
    }
}
