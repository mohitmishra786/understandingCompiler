/* Exercise 1: the loop calls a function of another file for every pixel. The
 * program is built without link-time optimization, and that cannot be changed.
 * Move something, so that the compiler sees the function. No text may exist twice. */
#include "pixel.h"

long brightness(const unsigned char *rgb, int pixels)
{
    long sum = 0;
    for (int i = 0; i < pixels; i++)
        sum += gray(rgb[3 * i], rgb[3 * i + 1], rgb[3 * i + 2]);
    return sum;
}
