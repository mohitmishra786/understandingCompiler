/* The depth of the sea on a grid, read in two orders. */
#include "../common/bench.h"
#include "c/sea.h"
static int depth[SIDE][SIDE];
static volatile long sink;

static void rows(void *unused) { (void)unused; sink = deep_by_rows(depth, 200); }
static void columns(void *unused) { (void)unused; sink = deep_by_columns(depth, 200); }

int main(void)
{
    for (int r = 0; r < SIDE; r++)
        for (int c = 0; c < SIDE; c++)
            depth[r][c] = r ^ c;
    bench_header();
    bench("row after row", rows, 0, (double)SIDE * SIDE);
    bench("column after column", columns, 0, (double)SIDE * SIDE);
}
