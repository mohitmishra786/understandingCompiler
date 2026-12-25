#include <emmintrin.h>

// ANCHOR: one
void limit_one(int *x, long n, int most)
{
    for (long i = 0; i < n; i++)
        if (x[i] > most)
            x[i] = most;
}
// ANCHOR_END: one

// ANCHOR: four
void limit_four(int *x, long n, int most) /* n is a multiple of 4 */
{
    __m128i m = _mm_set1_epi32(most);
    for (long i = 0; i < n; i += 4) {
        __m128i v = _mm_loadu_si128((const __m128i *)(x + i));
        __m128i above = _mm_cmpgt_epi32(v, m); /* all bits, or none */
        v = _mm_or_si128(_mm_and_si128(above, m),
                         _mm_andnot_si128(above, v));
        _mm_storeu_si128((__m128i *)(x + i), v);
    }
}
// ANCHOR_END: four
