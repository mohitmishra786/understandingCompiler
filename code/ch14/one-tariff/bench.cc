/* The price of 1024 letters. */
#include "../common/bench.h"
#include "cpp/tariff.h"
int total(const tariff &t, const int *weight, int n);
int total_letters(const letter &t, const int *weight, int n);
constexpr int COUNT = 1024, REPEAT = 100;
static int weight[COUNT];
static volatile int sink;

static void any(void *t)
{
    for (int r = 0; r < REPEAT; r++)
        sink = total(*static_cast<const tariff *>(t), weight, COUNT);
}

static void letters(void *t)
{
    for (int r = 0; r < REPEAT; r++)
        sink = total_letters(*static_cast<const letter *>(static_cast<tariff *>(t)), weight, COUNT);
}

int main()
{
    static letter l;
    tariff *t = &l;
    for (int i = 0; i < COUNT; i++)
        weight[i] = i * 37 % 100;
    bench_header();
    bench("any tariff", any, t, (double)COUNT * REPEAT);
    bench("letters", letters, t, (double)COUNT * REPEAT);
}
