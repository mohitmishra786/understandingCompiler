#include <emmintrin.h>
#include <stdatomic.h>
#include <x86intrin.h>

// ANCHOR: send
/* The price goes to memory, and not into the cache. */
void send_price(int *price, atomic_int *ready, int value)
{
    _mm_stream_si32(price, value);
    _mm_sfence(); /* the stores above first */
    atomic_store_explicit(ready, 1, memory_order_release);
}
// ANCHOR_END: send

// ANCHOR: clock
/* The clock of the processor, when the work in front is done. */
unsigned long long clock_now(void)
{
    _mm_lfence();
    return __rdtsc();
}
// ANCHOR_END: clock

// ANCHOR: fill
void fill(int *to, long n, int x)
{
    for (long i = 0; i < n; i++)
        to[i] = x;
}

/* `to` is a multiple of 16, and n a multiple of 4. */
void fill_past(int *to, long n, int x)
{
    for (long i = 0; i < n; i += 4)
        _mm_stream_si128((__m128i *)(to + i), _mm_set1_epi32(x));
    _mm_sfence();
}
// ANCHOR_END: fill
