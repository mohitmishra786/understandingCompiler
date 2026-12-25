#include <stdint.h>

// ANCHOR: column
/* The grid lies in memory row after row, `width` numbers each. */
int64_t column_sum(const int32_t *grid, long rows,
                   long width, long column)
{
    int64_t total = 0;
    for (long r = 0; r < rows; r++)
        total += grid[r * width + column];
    return total;
}
// ANCHOR_END: column
