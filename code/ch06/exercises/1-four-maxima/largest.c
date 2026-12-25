/* Exercise 1: the largest number of an array, with four chains in place of
 * one. n is at least 1. This attempt finds the wrong number for some arrays.
 * It has two mistakes: one shows when all numbers are negative, and the other
 * one when n is not a multiple of 4. */

int largest(const int *x, long n)
{
    int a = 0, b = 0, c = 0, d = 0;
    for (long i = 0; i + 4 <= n; i += 4) {
        a = x[i] > a ? x[i] : a;
        b = x[i + 1] > b ? x[i + 1] : b;
        c = x[i + 2] > c ? x[i + 2] : c;
        d = x[i + 3] > d ? x[i + 3] : d;
    }
    a = b > a ? b : a;
    c = d > c ? d : c;
    return c > a ? c : a;
}
