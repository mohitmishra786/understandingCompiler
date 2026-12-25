/* A byte counts to 255. After 256 rounds with a comma in the same lane it is 0
 * again. So empty the counters after at most 255 rounds and start a new block.
 *
 * _mm_sad_epu8 runs once for each block and not in each round. It adds eight
 * bytes to a number of 64 bits, so nothing is lost. A common wrong answer is a
 * block of 256 rounds, which fails only for a text full of commas. */
#include <emmintrin.h>

long commas(const char *text, long n)
{
    const __m128i comma = _mm_set1_epi8(','), zero = _mm_setzero_si128();
    __m128i sums = zero;
    for (long i = 0; i < n;) {
        long end = n - i > 255 * 16 ? i + 255 * 16 : n;
        __m128i counters = zero;
        for (; i < end; i += 16) {
            __m128i piece = _mm_loadu_si128((const __m128i *)(text + i));
            counters = _mm_sub_epi8(counters, _mm_cmpeq_epi8(piece, comma));
        }
        sums = _mm_add_epi64(sums, _mm_sad_epu8(counters, zero));
    }
    return _mm_cvtsi128_si64(sums) + _mm_cvtsi128_si64(_mm_srli_si128(sums, 8));
}
