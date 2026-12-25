#include "check.h"
#include "pair.h"
_Bool enter_cpp(atomic_int *, const atomic_int *), enter_rs(atomic_int *, const atomic_int *);
static struct { _Alignas(64) atomic_int left; _Alignas(64) atomic_int right; } room[PAIR_CELLS];
static _Bool left_in[PAIR_CELLS], right_in[PAIR_CELLS];

static void left(int i) { left_in[i] = enter_cpp(&room[i].left, &room[i].right); }
static void right(int i) { right_in[i] = enter_rs(&room[i].right, &room[i].left); }

static void check(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        CHECK_SAME(left_in[i] && right_in[i], 0, i);
        room[i].left = room[i].right = 0;
    }
}

int main(void)
{
    pair_run((struct pair){2000, left, right, check});
    puts("ok");
}
