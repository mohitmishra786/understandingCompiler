// ANCHOR: sunny
/* The minutes of sunshine on all days with more than an hour of it. */
int sunny(const int *minutes, int days)
{
    int sum = 0;
    for (int i = 0; i < days; i++)
        if (minutes[i] > 60)
            sum += minutes[i];
    return sum;
}
// ANCHOR_END: sunny
