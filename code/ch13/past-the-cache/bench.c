/* A store with each kind of fence behind it, and two ways to fill 64 MB. */
#include "../common/bench.h"
#include <emmintrin.h>
#include <stdatomic.h>
void fill(int *to, long n, int x), fill_past(int *to, long n, int x);
enum { COUNT = 200000, INTS = 16 << 20, LINES = INTS / 16 };
static volatile int at[16];
static _Alignas(64) int large[INTS];

#define STORE_AND(name, line)                                                 \
    static void name(void *p)                                                 \
    {                                                                         \
        (void)p;                                                              \
        for (int i = 0; i < COUNT; i++) {                                     \
            at[i % 16] = i;                                                   \
            line;                                                             \
        }                                                                     \
    }
STORE_AND(alone, (void)0)
STORE_AND(with_sfence, _mm_sfence())
STORE_AND(with_lfence, _mm_lfence())
STORE_AND(with_mfence, _mm_mfence())
STORE_AND(with_c_fence, atomic_thread_fence(memory_order_seq_cst))
static void cached(void *p) { (void)p, fill(large, INTS, 5); }
static void past(void *p) { (void)p, fill_past(large, INTS, 5); }

int main(void)
{
    bench_header();
    bench("store", alone, NULL, COUNT);
    bench("store, sfence", with_sfence, NULL, COUNT);
    bench("store, lfence", with_lfence, NULL, COUNT);
    bench("store, mfence", with_mfence, NULL, COUNT);
    bench("store, fence of C", with_c_fence, NULL, COUNT);
    printf("64 bytes of 64 MB:\n");
    bench("fill", cached, NULL, LINES);
    bench("fill_past", past, NULL, LINES);
}
