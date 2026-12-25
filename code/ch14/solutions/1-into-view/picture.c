/* The loop is unchanged. Without a call it can also use vectors at -O3. */
#include "pixel.h"

long brightness(const unsigned char *rgb, int pixels)
{
    long sum = 0;
    for (int i = 0; i < pixels; i++)
        sum += gray(rgb[3 * i], rgb[3 * i + 1], rgb[3 * i + 2]);
    return sum;
}
