/* Replaces a reading below 0. In another file, and hardly ever called. */
int repair(int reading);

// ANCHOR: clean
void clean(int *x, long n)
{
    for (long i = 0; i < n; i++)
        if (x[i] < 0)
            x[i] = repair(x[i]);
}
// ANCHOR_END: clean

// ANCHOR: hints
void clean_rare(int *x, long n)
{
    for (long i = 0; i < n; i++)
        if (__builtin_expect(x[i] < 0, 0)) /* we expect "no" */
            x[i] = repair(x[i]);
}

void clean_wrong(int *x, long n)
{
    for (long i = 0; i < n; i++)
        if (__builtin_expect(x[i] < 0, 1)) /* wrong, it is not "yes" */
            x[i] = repair(x[i]);
}
// ANCHOR_END: hints
