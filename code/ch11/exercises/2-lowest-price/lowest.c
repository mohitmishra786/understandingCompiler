/* Exercise 2: find the lowest of `n` prices, where n is a multiple of 4 and
 * not 0. The loop keeps the lowest price of each of the four lanes. The end is
 * missing: it returns lane 0 and forgets the other three. */
#include <emmintrin.h>

static __m128i lower(__m128i a, __m128i b) /* SSE2 has no such instruction */
{
    __m128i less = _mm_cmpgt_epi32(b, a);
    return _mm_or_si128(_mm_and_si128(less, a), _mm_andnot_si128(less, b));
}

int lowest(const int *price, int n)
{
    __m128i low = _mm_loadu_si128((const __m128i *)price);
    for (int i = 4; i < n; i += 4)
        low = lower(low, _mm_loadu_si128((const __m128i *)(price + i)));
    return _mm_cvtsi128_si32(low);
}
