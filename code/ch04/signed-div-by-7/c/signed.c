#include <stdint.h>

// ANCHOR: seventh
int seventh(int x)
{
    return x / 7;
}

int seventh_by_hand(int x)
{
    int down = (int)((int64_t)x * 2454267027 >> 34);
    return down + (x < 0);
}
// ANCHOR_END: seventh
