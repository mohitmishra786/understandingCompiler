#include "check.h"
int add(int, int), ref_add(int, int);
#ifndef _MSC_VER
int add_cpp(int, int), add_rs(int, int), add_zig(int, int);
#endif

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        /* Half of the range, because the sum has to fit into an int. */
        int a = (int)check_input(i) / 2, b = (int)random_u32() / 2;
        CHECK_SAME(add(a, b), ref_add(a, b), a);
#ifndef _MSC_VER
        CHECK_SAME(add_cpp(a, b), ref_add(a, b), a);
        CHECK_SAME(add_rs(a, b), ref_add(a, b), a);
        CHECK_SAME(add_zig(a, b), ref_add(a, b), a);
#endif
    }
    puts("ok");
}
