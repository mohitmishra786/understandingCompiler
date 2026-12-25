// ANCHOR: grid
int cell(int grid[8][10], long row, long column)
{
    return grid[row][column];
}

int cell_flat(const int *grid, long width, long row, long column)
{
    return grid[row * width + column];
}
// ANCHOR_END: grid

// ANCHOR: rows
int cell_rows(int *const *rows, long row, long column)
{
    return rows[row][column];
}
// ANCHOR_END: rows
