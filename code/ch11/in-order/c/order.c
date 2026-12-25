// ANCHOR: behind
void add_previous(int *x, long n) /* reads what the last round wrote */
{
    for (long i = 1; i < n; i++)
        x[i] += x[i - 1];
}
// ANCHOR_END: behind

// ANCHOR: ahead
void add_next(int *x, long n) /* reads what the next round will write */
{
    for (long i = 0; i < n - 1; i++)
        x[i] += x[i + 1];
}
// ANCHOR_END: ahead

// ANCHOR: far
void add_eighth(int *x, long n) /* reads what is eight rounds old */
{
    for (long i = 8; i < n; i++)
        x[i] += x[i - 8];
}
// ANCHOR_END: far
