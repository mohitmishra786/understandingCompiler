#include "check.h"
#include "turn.h"
enum { LINES = 256 }; /* the model keeps the 256 lines that were used last */
static unsigned char from[SIDE][SIDE], to[SIDE][SIDE];
static long last_use[2 * SIDE * SIDE / 64], line_at[LINES], now, loads;
static int slot_of[2 * SIDE * SIDE / 64];

static void touch(long line)
{
    now++;
    if (slot_of[line] && line_at[slot_of[line] - 1] == line) {
        last_use[line] = now;
        return;
    }
    int oldest = 0;
    for (int k = 0; k < LINES; k++) {
        if (line_at[k] < 0) {
            oldest = k;
            break;
        }
        if (last_use[line_at[k]] < last_use[line_at[oldest]])
            oldest = k;
    }
    loads++;
    line_at[oldest] = line;
    slot_of[line] = oldest + 1;
    last_use[line] = now;
}

static void copy(int r, int c)
{
    to[c][r] = from[r][c];
    touch((long)(r * SIDE + c) / 64);
    touch((long)(SIDE * SIDE + c * SIDE + r) / 64);
}

int main(void)
{
    for (int k = 0; k < LINES; k++)
        line_at[k] = -1;
    for (int r = 0; r < SIDE; r++)
        for (int c = 0; c < SIDE; c++)
            from[r][c] = (unsigned char)random_u32();
    turn(copy);
    for (int r = 0; r < SIDE; r++)
        for (int c = 0; c < SIDE; c++)
            CHECK_SAME(to[c][r], from[r][c], r * SIDE + c);
    printf("%ld lines were loaded, and %d are in the two pictures\n", loads, 2 * SIDE * SIDE / 64);
    CHECK_SAME(loads <= 3 * SIDE * SIDE / 64, 1, loads);
    return 0;
}
