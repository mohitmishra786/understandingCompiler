#include "check.h"
long leaf(long, long), ref_leaf(long, long);
int pick_digit(int), ref_pick_digit(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        long a = (int)check_input(i) / 2, b = (int)random_u32() / 2;
        CHECK_SAME(leaf(a, b), ref_leaf(a, b), a);
        CHECK_SAME(pick_digit((int)a), ref_pick_digit((int)a), a);
    }
    puts("ok");
}
