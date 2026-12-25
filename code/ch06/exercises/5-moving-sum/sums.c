/* Exercise 5: out[i] is the sum of the `width` numbers that start at x[i], for
 * each i from 0 to n - width. width is from 1 to n. The plain way adds `width`
 * numbers for each result. Two neighboring sums have nearly all of them in
 * common, so one addition and one subtraction are enough. This attempt has
 * forgotten the subtraction. */
#include <stdint.h>

void moving_sums(uint32_t *out, const uint32_t *x, long n, long width)
{
    uint32_t sum = 0;
    for (long i = 0; i < width; i++)
        sum += x[i];
    out[0] = sum;
    for (long i = 1; i + width <= n; i++) {
        sum += x[i + width - 1];
        out[i] = sum;
    }
}
