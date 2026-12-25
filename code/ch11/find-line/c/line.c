#include <emmintrin.h>

// ANCHOR: find
long line_end(const char *text, long n) /* n is a multiple of 16 */
{
    const __m128i wanted = _mm_set1_epi8('\n');
    for (long i = 0; i < n; i += 16) {
        __m128i piece = _mm_loadu_si128((const __m128i *)(text + i));
        __m128i same = _mm_cmpeq_epi8(piece, wanted);
        int bits = _mm_movemask_epi8(same); /* one bit for each byte */
        if (bits)
            return i + __builtin_ctz((unsigned)bits);
    }
    return n;
}
// ANCHOR_END: find

// ANCHOR: plain
long line_end_plain(const char *text, long n)
{
    long i = 0;
    while (i < n && text[i] != '\n')
        i++;
    return i;
}
// ANCHOR_END: plain
