#include "check.h"
int cell(int[8][10], long, long), cell_flat(const int *, long, long, long);
int cell_rows(int *const *, long, long);

int main(void)
{
    static int grid[8][10];
    int *rows[8];
    for (int r = 0; r < 8; r++) {
        rows[r] = grid[r];
        for (int c = 0; c < 10; c++)
            grid[r][c] = 100 * r + c;
    }
    for (int r = 0; r < 8; r++)
        for (int c = 0; c < 10; c++) {
            CHECK_SAME(cell(grid, r, c), 100 * r + c, r);
            CHECK_SAME(cell_flat(&grid[0][0], 10, r, c), 100 * r + c, r);
            CHECK_SAME(cell_rows(rows, r, c), 100 * r + c, r);
        }
    puts("ok");
}
