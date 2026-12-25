#include "check.h"
#include "pair.h"
#include "../c/room.h"
static struct room rooms[PAIR_CELLS];
static bool left_in[PAIR_CELLS], right_in[PAIR_CELLS];

static void left(int i) { left_in[i] = left_enters_sc(&rooms[i]); }
static void right(int i) { right_in[i] = right_enters_sc(&rooms[i]); }

static void look(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        CHECK_SAME(left_in[i] && right_in[i], 0, i);
        rooms[i].left = rooms[i].right = 0;
    }
}

int main(void)
{
    struct room r = {0};
    CHECK_SAME(left_enters(&r), 1, 0);
    CHECK_SAME(right_enters(&r), 0, 0);
    r = (struct room){0};
    CHECK_SAME(left_enters_ra(&r), 1, 0);
    CHECK_SAME(right_enters_ra(&r), 0, 0);
    pair_run((struct pair){500, left, right, look});
    puts("ok");
}
