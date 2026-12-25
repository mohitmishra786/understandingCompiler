/* `out` is the value at the end of each block, named after the block that made it. In the
 * beginning nothing is known. Go over the blocks until nothing changes. If the two ways bring
 * two known values that differ, the block needs a phi, and the phi is its value.
 *
 * The common mistake is to take "not known yet" for a value of its own. Then each loop gets a
 * phi, because at the first visit its end was not seen yet. */
#include "meet.h"
enum { UNKNOWN = -1 };

static int arriving(const struct block *b, int i, const int *out, const bool *phi)
{
    int first = b[i].ways > 0 ? out[b[i].from[0]] : i;
    int second = b[i].ways > 1 ? out[b[i].from[1]] : first;
    if (phi[i] || (first != second && first != UNKNOWN && second != UNKNOWN))
        return BLOCKS + i; /* a new value */
    return first != UNKNOWN ? first : second;
}

void meet(const struct block *b, int blocks, bool *phi)
{
    int out[BLOCKS];
    for (int i = 0; i < blocks; i++)
        out[i] = UNKNOWN, phi[i] = false;
    for (bool changed = true; changed;) {
        changed = false;
        for (int i = 0; i < blocks; i++) {
            int in = arriving(b, i, out, phi), now = b[i].sets ? i : in;
            phi[i] = in == BLOCKS + i;
            changed |= now != out[i];
            out[i] = now;
        }
    }
}
