/* The promise said that n is at least 1. The compiler believed it and removed
 * the question at the end, so an empty list led to a division by zero.
 *
 * What is true is that n is never negative, and that can still be promised.
 * But what does it buy? One comparison before a loop. A promise is worth it
 * inside of a loop that runs often, and only if a test build checks it. */
int mean(const int *x, int n)
{
    if (n < 0)
        __builtin_unreachable();
    long long sum = 0;
    for (int i = 0; i < n; i++)
        sum += x[i];
    return n == 0 ? 0 : (int)(sum / n);
}
