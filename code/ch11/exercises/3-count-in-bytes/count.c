/* Exercise 3: count the commas in `n` letters, where n is a multiple of 16.
 * Each of the 16 lanes has a counter of its own, so nothing has to be made
 * wider in the loop. The function is right for short texts and wrong for long
 * ones. Find out when it fails, and repair it without giving up the counters
 * with 8 bits. */
#include <emmintrin.h>

long commas(const char *text, long n)
{
    const __m128i comma = _mm_set1_epi8(',');
    __m128i counters = _mm_setzero_si128();
    for (long i = 0; i < n; i += 16) {
        __m128i piece = _mm_loadu_si128((const __m128i *)(text + i));
        /* a match is -1, so subtract it */
        counters = _mm_sub_epi8(counters, _mm_cmpeq_epi8(piece, comma));
    }
    /* add up 8 and 8 neighboring bytes, which gives two numbers of 64 bits */
    __m128i sums = _mm_sad_epu8(counters, _mm_setzero_si128());
    return _mm_cvtsi128_si64(sums) + _mm_cvtsi128_si64(_mm_srli_si128(sums, 8));
}
