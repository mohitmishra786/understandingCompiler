// ANCHOR: total
extern int every;

long total(const int *reading, int n)
{
    long sum = 0;
    for (int i = 0; i < n; i += every)
        sum += reading[i];
    return sum;
}
// ANCHOR_END: total
