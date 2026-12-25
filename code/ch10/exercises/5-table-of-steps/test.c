#include "check.h"
struct place { int x, y; };
struct place move(struct place p, unsigned direction);

int main(void)
{
    struct place p = {0, 0};
    for (unsigned d = 0; d < 8; d++) { /* two steps each way, around a star */
        p = move(move(p, d), d);
        int want_x = d == 0 || d == 4 ? 0 : d < 4 ? 2 : -2;
        int want_y = d == 2 || d == 6 ? 0 : d < 2 || d == 7 ? 2 : -2;
        CHECK_SAME(p.x, want_x, d);
        CHECK_SAME(p.y, want_y, d);
        p.x = p.y = 0;
    }
    return 0;
}
