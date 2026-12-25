/* The warmest of 1024 readings. */
#include "../common/bench.h"
#include "c/station.h"
enum { COUNT = 1024, REPEAT = 200 };
static int raw[COUNT];
static volatile int sink;

static void all(void *p) { (void)p; for (int r = 0; r < REPEAT; r++) sink = warmest(raw, COUNT); }

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        raw[i] = i * 37 % 1024;
    bench_header();
    bench("warmest", all, NULL, (double)COUNT * REPEAT);
}
