#include "check.h"
#include "../c/sea.h"
long ref_deep_by_rows(const int depth[SIDE][SIDE], int), ref_deep_by_columns(const int depth[SIDE][SIDE], int);
static int depth[SIDE][SIDE];

int main(void)
{
    for (int round = 0; round < 3; round++) {
        for (int r = 0; r < SIDE; r++)
            for (int c = 0; c < SIDE; c++)
                depth[r][c] = (int)random_u32();
        int limit = depth[7][9];
        long want = ref_deep_by_rows(depth, limit);
        CHECK_SAME(ref_deep_by_columns(depth, limit), want, round);
        CHECK_SAME(deep_by_rows(depth, limit), want, round);
        CHECK_SAME(deep_by_columns(depth, limit), want, round);
    }
    puts("ok");
}
