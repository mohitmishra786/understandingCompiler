#include <stdint.h>

// ANCHOR: phases
/* Phase 1: each number is made from the one before. */
void make_samples(int *samples, long count, uint32_t seed)
{
    for (long i = 0; i < count; i++) {
        seed = seed * 1664525 + 1013904223;
        samples[i] = (int)(seed >> 20);
    }
}

/* Phase 2: how many samples are above a limit? */
long count_above(const int *samples, long count, int limit)
{
    long above = 0;
    for (long i = 0; i < count; i++)
        above += samples[i] > limit;
    return above;
}
// ANCHOR_END: phases
