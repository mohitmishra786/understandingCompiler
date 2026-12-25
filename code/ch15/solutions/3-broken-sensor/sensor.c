/* The bits of a NAN are known: all bits of the exponent are 1, and the fraction is not
 * zero. With the sign removed, it is a number above 0x7f800000, the bits of infinity.
 * These are integers, and -ffast-math says nothing about integers. */
#include <stdint.h>
#include <string.h>

int broken(const float *reading, int n)
{
    int count = 0;
    for (int i = 0; i < n; i++) {
        uint32_t bits;
        memcpy(&bits, &reading[i], sizeof bits);
        count += (bits & 0x7fffffff) > 0x7f800000;
    }
    return count;
}
