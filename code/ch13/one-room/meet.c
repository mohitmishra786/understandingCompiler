/* Let two threads enter the same room, a million times. */
#include <stdio.h>
#include "../common/pair.h"
#include "c/room.h"

static struct room rooms[PAIR_CELLS];
static bool left_in[PAIR_CELLS], right_in[PAIR_CELLS];
static int people[3];

static void left(int i) { left_in[i] = left_enters(&rooms[i]); }
static void right(int i) { right_in[i] = right_enters(&rooms[i]); }
static void left_ra(int i) { left_in[i] = left_enters_ra(&rooms[i]); }
static void right_ra(int i) { right_in[i] = right_enters_ra(&rooms[i]); }
static void left_sc(int i) { left_in[i] = left_enters_sc(&rooms[i]); }
static void right_sc(int i) { right_in[i] = right_enters_sc(&rooms[i]); }

static void count(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        people[left_in[i] + right_in[i]]++;
        rooms[i].left = rooms[i].right = 0;
    }
}

static void show(const char *name, pair_side *a, pair_side *b)
{
    people[0] = people[1] = people[2] = 0;
    pair_run((struct pair){1000000 / PAIR_CELLS, a, b, count});
    printf("%-16s nobody %7d   one %7d   both %7d\n", name, people[0], people[1], people[2]);
}

int main(void)
{
    show("relaxed", left, right);
    show("release, acquire", left_ra, right_ra);
    show("seq_cst", left_sc, right_sc);
}
