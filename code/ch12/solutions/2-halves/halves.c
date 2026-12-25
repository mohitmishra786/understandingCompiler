#include <stdint.h>
/* Two shifts say the same thing about the value and nothing about memory. The
 * compilers know this pattern as a rotation by 16.
 *
 * memcpy into two uint16_t and back is correct as well. A union is allowed in
 * C, but not in C++.
 *
 * `char *` would be a common wrong repair: it may read everything, but the
 * code then depends on the order of the bytes, and it is easy to get four
 * indexes wrong. */
void exchange(uint32_t *x, int n)
{
    for (int i = 0; i < n; i++)
        x[i] = x[i] << 16 | x[i] >> 16;
}
