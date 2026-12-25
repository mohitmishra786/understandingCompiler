/* The last vector starts at n - 4, wherever the loop has stopped. It may
 * compute up to three numbers again. That is harmless here, because it reads
 * `in` and writes the same results to `out` once more.
 *
 * If `out` and `in` are the same array, the function would double some numbers
 * twice. So load the last four numbers before the loop writes anything. The
 * test calls the function in both ways. */
#include <emmintrin.h>

void twice(int *out, const int *in, long n)
{
    __m128i last = _mm_loadu_si128((const __m128i *)(in + n - 4));
    for (long i = 0; i + 4 <= n; i += 4) {
        __m128i v = _mm_loadu_si128((const __m128i *)(in + i));
        _mm_storeu_si128((__m128i *)(out + i), _mm_add_epi32(v, v));
    }
    _mm_storeu_si128((__m128i *)(out + n - 4), _mm_add_epi32(last, last));
}
