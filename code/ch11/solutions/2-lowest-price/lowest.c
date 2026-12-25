/* Four lanes hold four candidates. Move the upper two down and compare: two
 * candidates are left. Move the second one down and compare again. In general
 * this takes log2 of the number of lanes.
 *
 * _MM_SHUFFLE lists the source of each lane from the highest to the lowest. A
 * common wrong answer moves only once and is right for three prices of four. */
#include <emmintrin.h>

static __m128i lower(__m128i a, __m128i b)
{
    __m128i less = _mm_cmpgt_epi32(b, a);
    return _mm_or_si128(_mm_and_si128(less, a), _mm_andnot_si128(less, b));
}

int lowest(const int *price, int n)
{
    __m128i low = _mm_loadu_si128((const __m128i *)price);
    for (int i = 4; i < n; i += 4)
        low = lower(low, _mm_loadu_si128((const __m128i *)(price + i)));
    low = lower(low, _mm_shuffle_epi32(low, _MM_SHUFFLE(3, 2, 3, 2)));
    low = lower(low, _mm_shuffle_epi32(low, _MM_SHUFFLE(1, 1, 1, 1)));
    return _mm_cvtsi128_si32(low);
}
