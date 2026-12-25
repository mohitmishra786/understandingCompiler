/* The time for one order, with both versions. */
#include "../common/bench.h"
#include "c/bill.h"
enum { ORDERS = 1000, REPEAT = 1000 };
static struct order o[ORDERS];
static volatile int sink;

static void old(void *p) { (void)p; for (int i = 0; i < REPEAT; i++) sink = bill(o, ORDERS); }
static void new(void *p) { (void)p; for (int i = 0; i < REPEAT; i++) sink = bill_new(o, ORDERS); }

int main(void)
{
    for (int i = 0; i < ORDERS; i++)
        o[i] = (struct order){i % 7, i * 37 % 900, i * 131 % 4000};
    bench_header();
    bench("old", old, NULL, (double)ORDERS * REPEAT);
    bench("new", new, NULL, (double)ORDERS * REPEAT);
}
