/* Let the old time be 1. The part that we did not touch still takes
 * 1 - share. The other part takes share / factor. The speedup is the old time
 * divided by the new one.
 *
 * Common wrong answer: share * factor + (1 - share). It averages the two
 * factors. Times can be added, and factors cannot. */
double speedup(double share, double factor)
{
    return 1 / ((1 - share) + share / factor);
}
