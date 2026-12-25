#include "check.h"
#include "meet.h"
static const struct { int blocks; struct block b[BLOCKS]; unsigned phi; } test[] = {
    /* if with an assignment in one branch: 0 -> 1 -> 2, 0 -> 2 */
    {3, {{{0}, 0, true}, {{0}, 1, true}, {{0, 1}, 2, false}}, 1u << 2},
    /* the same without an assignment in the branch */
    {3, {{{0}, 0, true}, {{0}, 1, false}, {{0, 1}, 2, false}}, 0},
    /* a loop that changes the variable: 0 -> 1 -> 2 -> 1, 1 -> 3 */
    {4, {{{0}, 0, true}, {{0, 2}, 2, false}, {{1}, 1, true}, {{1}, 1, false}}, 1u << 1},
    /* a loop that only reads it */
    {4, {{{0}, 0, true}, {{0, 2}, 2, false}, {{1}, 1, false}, {{1}, 1, false}}, 0},
    /* an if inside of a loop: 0 -> 1 -> 2 -> 3 -> 4 -> 1, 2 -> 4, 1 -> 5. Two are needed */
    {6, {{{0}, 0, true}, {{0, 4}, 2, false}, {{1}, 1, false}, {{2}, 1, true}, {{2, 3}, 2, false}, {{1}, 1, false}},
     1u << 1 | 1u << 4},
    /* both branches set it, and the block behind them sets it again before a loop */
    {6, {{{0}, 0, false}, {{0}, 1, true}, {{0}, 1, true}, {{1, 2}, 2, true}, {{3, 5}, 2, false}, {{4}, 1, false}},
     1u << 3},
};

int main(void)
{
    for (int t = 0; t < (int)(sizeof test / sizeof *test); t++) {
        bool phi[BLOCKS] = {false};
        meet(test[t].b, test[t].blocks, phi);
        for (int i = 0; i < test[t].blocks; i++)
            CHECK_SAME(phi[i], test[t].phi >> i & 1, t * 10 + i);
    }
    puts("ok");
}
