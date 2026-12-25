#include "check.h"
#include "pair.h"
#include "../c/mail.h"
static struct mail box[PAIR_CELLS];
static int seen[PAIR_CELLS];

static void writer(int i) { put_release(&box[i], 500); }
static void reader(int i) { seen[i] = look_acquire(&box[i]); }

static void check(void)
{
    for (int i = 0; i < PAIR_CELLS; i++) {
        CHECK_SAME(seen[i] == -1 || seen[i] == 500, 1, seen[i]);
        box[i].price = box[i].ready = 0;
    }
}

int main(void)
{
    struct mail m = {0};
    CHECK_SAME(look(&m), -1, 0);
    CHECK_SAME(look_acquire(&m), -1, 0);
    put(&m, 7);
    CHECK_SAME(look(&m), 7, 7);
    put_release(&m, 8);
    CHECK_SAME(look_acquire(&m), 8, 8);
    pair_run((struct pair){2000, writer, reader, check});
    puts("ok");
}
