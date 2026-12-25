#include "check.h"
void swap_plain(int *, int *), swap_xor(int *, int *);
int swapped_difference(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int a = (int)check_input(i), b = (int)random_u32(), c = a, d = b;
        swap_plain(&c, &d);
        CHECK_SAME(c, b, a);
        CHECK_SAME(d, a, a);
        swap_xor(&c, &d);
        CHECK_SAME(c, a, a);
        CHECK_SAME(d, b, a);
        swap_plain(&c, &c);
        CHECK_SAME(c, a, a);
        swap_xor(&c, &c); /* the fault that the text shows */
        CHECK_SAME(c, 0, a);
        a >>= 2;
        b >>= 2;
        CHECK_SAME(swapped_difference(a, b), b - a, a);
    }
    puts("ok");
}
