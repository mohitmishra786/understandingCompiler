#include "check.h"
typedef int64_t column_fn(const int32_t *, long, long, long);
column_fn column_sum, ref_column_sum;

int main(void)
{
    static int32_t grid[400];
    for (int round = 0; round < 50000; round++) {
        long rows = random_below(21), width = 1 + random_below(20);
        long column = random_below((int)width);
        for (int i = 0; i < 400; i++)
            grid[i] = (int32_t)random_u32();
        CHECK_SAME(column_sum(grid, rows, width, column),
                   ref_column_sum(grid, rows, width, column), rows);
    }
    puts("ok");
}
