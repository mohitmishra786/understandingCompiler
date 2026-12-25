// ANCHOR: step
/* The largest rise from one measurement to the next. */
int largest_step(const int *heights, long count)
{
    int best = 0;
    for (long i = 1; i < count; i++) {
        int step = heights[i] - heights[i - 1];
        if (step > best)
            best = step;
    }
    return best;
}
// ANCHOR_END: step
