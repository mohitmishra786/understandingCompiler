/* The time for one round of the three loops. */
#include "../common/bench.h"
#include "c/kept.h"
enum { ROUNDS = 100000 };
static void run_naive(void *p) { (void)p; naive(ROUNDS); }
static void run_used(void *p) { (void)p; used(ROUNDS); }
static void run_hidden(void *p) { (void)p; hidden(ROUNDS); }

int main(void)
{
    bench_header();
    bench("naive", run_naive, NULL, ROUNDS);
    bench("used", run_used, NULL, ROUNDS);
    bench("hidden", run_hidden, NULL, ROUNDS);
}
