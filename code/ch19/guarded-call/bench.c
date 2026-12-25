/* A thousand prices, with the function that the guard expects and with another one. */
#include "../common/bench.h"
#include "c/guard.h"
enum { N = 1000 };
static int cents[N];
static volatile long sink;
static void call_plain(void *a) { (void)a; sink = total(cents, N, plain); }
static void guard_plain(void *a) { (void)a; sink = total_guarded(cents, N, plain); }
static void call_reduced(void *a) { (void)a; sink = total(cents, N, reduced); }
static void guard_reduced(void *a) { (void)a; sink = total_guarded(cents, N, reduced); }

int main(void)
{
    for (int i = 0; i < N; i++)
        cents[i] = i * 37 % 5000;
    bench_header();
    bench("call, plain", call_plain, NULL, N);
    bench("guard, plain", guard_plain, NULL, N);
    bench("call, reduced", call_reduced, NULL, N);
    bench("guard, reduced", guard_reduced, NULL, N);
}
