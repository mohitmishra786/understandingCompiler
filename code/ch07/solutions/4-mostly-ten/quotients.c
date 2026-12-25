/* The loop is in a function that is always inlined. It is called twice, and
 * in the first call the divisor is the constant 10. In that copy the
 * compiler can use the multiplication of section 4.6, and the other copy
 * keeps the division.
 *
 * GCC and Clang can make such copies on their own when a call has a constant
 * argument. Here no call has one, so the question `d == 10` is what the
 * compiler needs from you. Writing 10 in one place and d in the other of two
 * loops is right too, but then every later change has to be made twice. */
#include <stdint.h>

__attribute__((always_inline))
static inline uint32_t add_all(const uint32_t *x, long n, uint32_t d)
{
    uint32_t total = 0;
    for (long i = 0; i < n; i++)
        total += x[i] / d;
    return total;
}

uint32_t quotients(const uint32_t *x, long n, uint32_t d)
{
    if (d == 10)
        return add_all(x, n, 10);
    return add_all(x, n, d);
}
