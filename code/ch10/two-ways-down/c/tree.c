// ANCHOR: down
/* The children of node i are 2 * i and 2 * i + 1. */
unsigned down(const int *node, unsigned size, int x)
{
    unsigned i = 1;
    while (i < size) {
        if (x > node[i])
            i = 2 * i + 1;
        else
            i = 2 * i;
    }
    return i;
}
// ANCHOR_END: down
