/* A maximum may be taken in any order, so four chains give the right result.
 * The start value has to be a number that cannot win wrongly. 0 wins against
 * negative numbers, and x[0] is always safe, because it is in the array.
 * What does not fit into a block of four goes into one of the chains at the
 * end.
 *
 * Common wrong answer: a second loop that starts at 0 again. It is correct and
 * reads everything twice. */

int largest(const int *x, long n)
{
    int a = x[0], b = a, c = a, d = a;
    long i = 0;
    for (; i + 4 <= n; i += 4) {
        a = x[i] > a ? x[i] : a;
        b = x[i + 1] > b ? x[i + 1] : b;
        c = x[i + 2] > c ? x[i + 2] : c;
        d = x[i + 3] > d ? x[i + 3] : d;
    }
    for (; i < n; i++)
        a = x[i] > a ? x[i] : a;
    a = b > a ? b : a;
    c = d > c ? d : c;
    return c > a ? c : a;
}
