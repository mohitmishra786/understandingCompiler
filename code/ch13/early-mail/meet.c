/* One thread puts a price of 500 into each box, and the other one looks. */
#include <stdio.h>
#include "../common/pair.h"
#include "c/mail.h"

static struct mail box[PAIR_CELLS];
static int seen[PAIR_CELLS];
static int nothing, right_price, no_price;

static void writer(int i) { put(&box[i], 500); }
static void reader(int i) { seen[i] = look(&box[i]); }
static void writer_ra(int i) { put_release(&box[i], 500); }
static void reader_ra(int i) { seen[i] = look_acquire(&box[i]); }

static void count(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        nothing += seen[i] == -1, right_price += seen[i] == 500, no_price += seen[i] == 0;
        box[i].price = box[i].ready = 0;
    }
}

static void show(const char *name, pair_side *a, pair_side *b)
{
    nothing = right_price = no_price = 0;
    pair_run((struct pair){10000000 / PAIR_CELLS, a, b, count});
    printf("%-16s no mail %8d   500 %8d   0 %8d\n", name, nothing, right_price, no_price);
}

int main(void)
{
    show("relaxed", writer, reader);
    show("release, acquire", writer_ra, reader_ra);
}
