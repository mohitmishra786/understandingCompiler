#include <stdatomic.h>

// ANCHOR: plain
int price, ready;

void offer(int kilos)
{
    price = kilos * 12 + 7;
    ready = 1;
}
// ANCHOR_END: plain

// ANCHOR: relaxed
atomic_int price_a, ready_a;

void offer_a(int kilos)
{
    int p = kilos * 12 + 7;
    atomic_store_explicit(&price_a, p, memory_order_relaxed);
    atomic_store_explicit(&ready_a, 1, memory_order_relaxed);
}
// ANCHOR_END: relaxed

// ANCHOR: release
void offer_r(int kilos)
{
    int p = kilos * 12 + 7;
    atomic_store_explicit(&price_a, p, memory_order_relaxed);
    atomic_store_explicit(&ready_a, 1, memory_order_release);
}
// ANCHOR_END: release
