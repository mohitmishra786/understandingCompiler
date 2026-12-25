#include "check.h"
#include "pair.h"
enum { WAYS = 3 };
void put_cpp(atomic_int *, atomic_int *, int), put_rs(atomic_int *, atomic_int *, int);
void put_zig(atomic_int *, atomic_int *, int);
int look_cpp(atomic_int *, atomic_int *), look_rs(atomic_int *, atomic_int *);
int look_zig(atomic_int *, atomic_int *);
static struct { _Alignas(64) atomic_int price; _Alignas(64) atomic_int ready; } box[PAIR_CELLS];
static int seen[PAIR_CELLS], way;

static void left(int i)
{
    atomic_int *price = &box[i].price, *ready = &box[i].ready;
    way == 0 ? put_cpp(price, ready, 500) : way == 1 ? put_rs(price, ready, 500) : put_zig(price, ready, 500);
}

static int look(int i)
{
    atomic_int *price = &box[i].price, *ready = &box[i].ready;
    return way == 0 ? look_cpp(price, ready) : way == 1 ? look_rs(price, ready) : look_zig(price, ready);
}

static void right(int i) { seen[i] = look(i); }

static void check(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        CHECK_SAME(seen[i] == -1 || seen[i] == 500, 1, seen[i]);
        CHECK_SAME(look(i), 500, i);
        box[i].price = box[i].ready = 0;
    }
}

int main(void)
{
    for (way = 0; way < WAYS; way++)
        pair_run((struct pair){700, left, right, check});
    puts("ok");
}
