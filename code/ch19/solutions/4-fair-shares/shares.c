/* Give each piece to the core that would finish it first. (share + 1) / speed is the time at
 * which this core would be ready, and the comparison multiplies crosswise to stay with whole
 * numbers.
 *
 * The common mistake is to compute pieces * speed / sum and to round. The rounding loses pieces,
 * and whoever gets the rest may be the slowest core. */
void shares(const int *speed, int cores, int pieces, int *share)
{
    for (int i = 0; i < cores; i++)
        share[i] = 0;
    for (int p = 0; p < pieces; p++) {
        int best = 0;
        for (int i = 1; i < cores; i++)
            if ((share[i] + 1) * speed[best] < (share[best] + 1) * speed[i])
                best = i;
        share[best]++;
    }
}
