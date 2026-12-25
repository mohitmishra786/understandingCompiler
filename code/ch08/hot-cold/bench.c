/* Count the customers with many points, in two layouts and two sizes. */
#include "../common/bench.h"
#include "c/customers.h"
enum { MANY = 1000000, FEW = 100 };
static struct customer whole[MANY];
static struct customer_hot hot[MANY];
static volatile long sink;

static void go_whole(void *n)
{
    for (int r = 0; r < MANY / *(int *)n; r++)
        sink = count_rich(whole, *(int *)n, 500);
}

static void go_split(void *n)
{
    for (int r = 0; r < MANY / *(int *)n; r++)
        sink = count_rich_split(hot, *(int *)n, 500);
}

int main(void)
{
    int few = FEW, many = MANY;
    for (int i = 0; i < MANY; i++)
        whole[i].points = hot[i].points = (int)(i * 2654435761u >> 22);
    bench_header();
    bench("100, together", go_whole, &few, MANY);
    bench("100, split", go_split, &few, MANY);
    bench("1000000, together", go_whole, &many, MANY);
    bench("1000000, split", go_split, &many, MANY);
}
