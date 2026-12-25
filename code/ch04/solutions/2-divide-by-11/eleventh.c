/* The result is right as long as x * excess < 2^s, with the excess
 * 11 * m - 2^s. The largest x is 255.
 *
 *    s     m   excess   2^s / excess
 *    8    24     8        32
 *    9    47     5       102.4
 *   10    94    10       102.4
 *   11   187     9       227.6
 *   12   373     7       585.1
 *
 * The first shift that is good for 255 is 12.
 *
 * Common wrong answer: a shift of 11. It is right up to 229 and fails at 230,
 * which a test with a few numbers does not find. */
#include <stdint.h>

unsigned eleventh(uint8_t x)
{
    return x * 373u >> 12;
}
