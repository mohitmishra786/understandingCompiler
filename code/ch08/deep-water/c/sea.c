#include "sea.h"

// ANCHOR: rows
long deep_by_rows(const int depth[SIDE][SIDE], int limit)
{
    long points = 0;
    for (int r = 0; r < SIDE; r++)
        for (int c = 0; c < SIDE; c++)
            points += depth[r][c] > limit;
    return points;
}
// ANCHOR_END: rows

// ANCHOR: columns
long deep_by_columns(const int depth[SIDE][SIDE], int limit)
{
    long points = 0;
    for (int c = 0; c < SIDE; c++)
        for (int r = 0; r < SIDE; r++)
            points += depth[r][c] > limit;
    return points;
}
// ANCHOR_END: columns
