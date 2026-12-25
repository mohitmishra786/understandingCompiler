/* Two threads count bytes. Each has a tally of its own. */
#include "../common/bench.h"
#include <pthread.h>
#include "c/tally.h"
enum { COUNT = 4000000 };
static unsigned char x[2][COUNT];
static struct { _Alignas(64) struct tally t[2]; } near;
static struct own_line apart[2];
struct work { struct tally *tally; int part; };

static void *count(void *arg)
{
    struct work *w = arg;
    count_kinds(w->tally, x[w->part], COUNT);
    return 0;
}

static void run(void *arg)
{
    struct work *w = arg;
    pthread_t other;
    pthread_create(&other, 0, count, &w[1]);
    count(&w[0]);
    pthread_join(other, 0);
}

static void alone(void *arg)
{
    count(arg);
}

int main(void)
{
    for (int i = 0; i < COUNT; i++)
        x[0][i] = x[1][i] = (unsigned char)(i * 2654435761u >> 24);
    struct work same[] = {{&near.t[0], 0}, {&near.t[1], 1}};
    struct work own[] = {{&apart[0].tally, 0}, {&apart[1].tally, 1}};
    bench_header();
    bench("one thread", alone, same, COUNT);
    bench("two, on one line", run, same, COUNT);
    bench("two, on two lines", run, own, COUNT);
}
