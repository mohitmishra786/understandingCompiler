/* Exercise 5: the mean of n numbers, and 0 for an empty list. Somebody has
 * added a promise to save the check at the start of the loop. Now the function
 * fails for one length. Find out which one, and remove as little as possible. */
int mean(const int *x, int n)
{
    if (n <= 0)
        __builtin_unreachable();
    long long sum = 0;
    for (int i = 0; i < n; i++)
        sum += x[i];
    return n == 0 ? 0 : (int)(sum / n);
}
