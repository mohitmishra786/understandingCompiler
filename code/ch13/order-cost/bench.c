/* The time of one store and of one load, by its memory order. */
#include "../common/bench.h"
#include <stdatomic.h>
enum { COUNT = 200000 };
static atomic_int at[16];
static volatile int sink;

#define STORES(name, order)                                                   \
    static void name(void *p)                                                 \
    {                                                                         \
        (void)p;                                                              \
        for (int i = 0; i < COUNT; i++)                                       \
            atomic_store_explicit(&at[i % 16], i, memory_order_##order);      \
    }
#define LOADS(name, order)                                                    \
    static void name(void *p)                                                 \
    {                                                                         \
        (void)p;                                                              \
        int sum = 0;                                                          \
        for (int i = 0; i < COUNT; i++)                                       \
            sum += atomic_load_explicit(&at[i % 16], memory_order_##order);   \
        sink = sum;                                                           \
    }
STORES(store_relaxed, relaxed)
STORES(store_release, release)
STORES(store_seq_cst, seq_cst)
LOADS(load_relaxed, relaxed)
LOADS(load_acquire, acquire)
LOADS(load_seq_cst, seq_cst)

int main(void)
{
    bench_header();
    bench("store, relaxed", store_relaxed, NULL, COUNT);
    bench("store, release", store_release, NULL, COUNT);
    bench("store, seq_cst", store_seq_cst, NULL, COUNT);
    bench("load, relaxed", load_relaxed, NULL, COUNT);
    bench("load, acquire", load_acquire, NULL, COUNT);
    bench("load, seq_cst", load_seq_cst, NULL, COUNT);
}
