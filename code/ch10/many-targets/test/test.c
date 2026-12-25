#include "check.h"
#include "../c/robot.h"
struct place ref_walk(const unsigned char *, long);

int main(void)
{
    const unsigned char way[] = {NORTH, FASTER, EAST, TURN};
    struct place p = walk(way, 4);
    CHECK_SAME(p.x == -1 && p.y == 3 && p.step == 3, 1, 0);
    for (int round = 0; round < 2000; round++) {
        unsigned char order[100];
        for (int i = 0; i < 100; i++)
            order[i] = (unsigned char)random_below(ORDERS);
        struct place a = walk(order, 100), b = ref_walk(order, 100);
        CHECK_SAME(a.x == b.x && a.y == b.y && a.step == b.step, 1, round);
    }
    puts("ok");
}
