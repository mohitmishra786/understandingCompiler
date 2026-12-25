// ANCHOR: far
int clip(int points); /* in another file */

long total_far(const int *points, long n)
{
    long total = 0;
    for (long i = 0; i < n; i++)
        total += clip(points[i]);
    return total;
}
// ANCHOR_END: far

// ANCHOR: near
static int clip_near(int points)
{
    return points > 100 ? 100 : points;
}

long total_near(const int *points, long n)
{
    long total = 0;
    for (long i = 0; i < n; i++)
        total += clip_near(points[i]);
    return total;
}
// ANCHOR_END: near
