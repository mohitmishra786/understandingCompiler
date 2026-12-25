// ANCHOR: loops
long sum_for(const int *p, long n)
{
    long sum = 0;
    for (long i = 0; i < n; i++)
        sum += p[i];
    return sum;
}

long sum_while(const int *p, long n)
{
    long sum = 0, i = 0;
    while (i < n) {
        sum += p[i];
        i++;
    }
    return sum;
}
// ANCHOR_END: loops

// ANCHOR: walk
long sum_walk(const int *p, long n)
{
    long sum = 0;
    for (const int *end = p + n; p < end; p++)
        sum += *p;
    return sum;
}
// ANCHOR_END: walk

// ANCHOR: do
/* Only for n > 0. */
long sum_do(const int *p, long n)
{
    long sum = 0, i = 0;
    do
        sum += p[i];
    while (++i < n);
    return sum;
}
// ANCHOR_END: do
