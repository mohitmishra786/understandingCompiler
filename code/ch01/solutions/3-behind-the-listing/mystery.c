/* The loop walks from p to p + 4 * n, so it visits n numbers of 4 bytes. Each
 * number is compared with zero, and only a negative one changes the sum, which
 * loses the number. Taking a negative number away makes the sum larger, so the
 * function adds up how far the numbers lie below zero.
 *
 * Common wrong answer: sum += p[i]. The listing subtracts. */
int mystery(const int *p, unsigned long n)
{
    int below = 0;
    for (unsigned long i = 0; i < n; i++)
        if (p[i] < 0)
            below -= p[i];
    return below;
}
