#include <immintrin.h>
#include <stdint.h>

// ANCHOR: plain
uint32_t eight_plain(const char *text)
{
    uint32_t value = 0;
    for (int i = 0; i < 8; i++)
        value = value * 10 + (uint32_t)(text[i] - '0');
    return value;
}
// ANCHOR_END: plain

// ANCHOR: pairs
__attribute__((target("sse4.1")))
uint32_t eight_digits(const char *text)
{
    const __m128i by_10 = _mm_set1_epi16(1 << 8 | 10);
    const __m128i by_100 = _mm_set1_epi32(1 << 16 | 100);
    __m128i x = _mm_loadl_epi64((const __m128i *)text);
    x = _mm_sub_epi8(x, _mm_set1_epi8('0'));
    x = _mm_maddubs_epi16(x, by_10);  /* to 4 numbers below 100 */
    x = _mm_madd_epi16(x, by_100);    /* to 2 numbers below 10000 */
    uint64_t two = (uint64_t)_mm_cvtsi128_si64(x);
    return (uint32_t)two * 10000 + (uint32_t)(two >> 32);
}
// ANCHOR_END: pairs
