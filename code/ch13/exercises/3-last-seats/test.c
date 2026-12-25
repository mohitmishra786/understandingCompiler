#include "check.h"
#include "pair.h"
_Bool reserve(atomic_int *, int);
static struct { _Alignas(64) atomic_int sold; } concert[PAIR_CELLS];
static int by_left[PAIR_CELLS], by_right[PAIR_CELLS];

static void left(int i) { by_left[i] = reserve(&concert[i].sold, 1); }
static void right(int i) { by_right[i] = reserve(&concert[i].sold, 1); }

static void count(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        CHECK_SAME(by_left[i] + by_right[i], 1, i);
        CHECK_SAME(concert[i].sold, 1, i);
        concert[i].sold = 0;
    }
}

int main(void)
{
    pair_run((struct pair){20000, left, right, count});
    return 0;
}
