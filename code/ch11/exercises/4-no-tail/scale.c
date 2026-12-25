/* Exercise 4: double `n` numbers, where n is at least 4. The loop with four at
 * a time leaves up to three numbers over, and a second loop does them one by
 * one. Remove the second loop. A vector may start anywhere, and it may cover a
 * number that was read before. Be careful that nothing is doubled twice. */
#include <emmintrin.h>

void twice(int *out, const int *in, long n)
{
    long i = 0;
    for (; i + 4 <= n; i += 4) {
        __m128i v = _mm_loadu_si128((const __m128i *)(in + i));
        _mm_storeu_si128((__m128i *)(out + i), _mm_add_epi32(v, v));
    }
    for (long k = i; k < n; k++)
        out[k] = 2 * in[k];
}
