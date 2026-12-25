#include "check.h"
int cheaper(int, int), ref_cheaper(int, int), cheaper_if(int, int), ref_cheaper_if(int, int);
int cheaper_cpp(int, int), cheaper_rs(int, int), cheaper_zig(int, int);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        int a = (int)check_input(i), b = i % 3 ? (int)random_u32() : a, want = a;
        if (b < want)
            want = b;
        CHECK_SAME(cheaper(a, b), want, a);
        CHECK_SAME(ref_cheaper(a, b), want, a);
        CHECK_SAME(cheaper_if(a, b), want, a);
        CHECK_SAME(ref_cheaper_if(a, b), want, a);
        CHECK_SAME(cheaper_cpp(a, b), want, a);
        CHECK_SAME(cheaper_rs(a, b), want, a);
        CHECK_SAME(cheaper_zig(a, b), want, a);
    }
    puts("ok");
}
