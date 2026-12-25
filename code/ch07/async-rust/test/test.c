#include "check.h"
#include "../c/by_hand.h"
bool ref_area_step(struct area *t, struct port *p);
unsigned area_rs(unsigned, unsigned, unsigned);
size_t area_size(void);

/* The numbers arrive at round `wait` and at round 2 * wait. */
static unsigned drive(bool (*step)(struct area *, struct port *), unsigned w, unsigned h, unsigned wait)
{
    struct area t = {0};
    struct port p = {0};
    for (unsigned round = 1;; round++) {
        if (round == wait || round == 2 * wait)
            p = (struct port){true, round == wait ? w : h};
        if (step(&t, &p)) {
            CHECK_SAME(round, 2 * wait, wait);
            return t.result;
        }
    }
}

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        unsigned w = check_input(i), h = random_u32(), wait = 1 + (unsigned)random_below(5);
        CHECK_SAME(drive(area_step, w, h, wait), w * h, w);
        CHECK_SAME(drive(ref_area_step, w, h, wait), w * h, w);
        CHECK_SAME(area_rs(w, h, wait), w * h, w);
    }
    CHECK_SAME(area_size(), 32, 0);
    puts("ok");
}
