/* The next sum has a new number at the end and has lost the first one. This is
 * the step from a product to an addition of section 6.13 once more: do not
 * compute a value from the start if it is a small step from the one before.
 *
 * With floats this would not be the same. Each step rounds, and the errors stay
 * in `sum` until the end. With whole numbers there is no error.
 *
 * Common wrong answer: subtracting x[i] in place of x[i - 1]. */
#include <stdint.h>

void moving_sums(uint32_t *out, const uint32_t *x, long n, long width)
{
    uint32_t sum = 0;
    for (long i = 0; i < width; i++)
        sum += x[i];
    out[0] = sum;
    for (long i = 1; i + width <= n; i++) {
        sum += x[i + width - 1] - x[i - 1];
        out[i] = sum;
    }
}
