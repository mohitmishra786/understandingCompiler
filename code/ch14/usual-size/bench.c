/* Pack orders. Of 100 orders, 99 use boxes of 12, and one uses boxes of 10. */
#include <stdio.h>
#include "../common/bench.h"
int boxes(int pieces, int per_box, int *left);
static int per_box[1024];

static void pack(void *p)
{
    long sum = 0;
    int left;
    for (int i = 0; i < 1024; i++)
        sum += boxes(i * 7, per_box[i], &left) + left;
    *(volatile long *)p = sum;
}

int main(void)
{
    long sum;
    for (int i = 0; i < 1024; i++)
        per_box[i] = i % 100 ? 12 : 10;
    bench_header();
    bench("boxes", pack, &sum, 1024);
}
