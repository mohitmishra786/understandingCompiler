#include "check.h"
int half(int), half_size(int), half_size_cpp(int), half_size_rs(int), half_size_zig(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        CHECK_SAME(half(x), x / 2, x);
        if (x < 0)
            continue;
        CHECK_SAME(half_size(x), x / 2, x);
        CHECK_SAME(half_size_cpp(x), x / 2, x);
        CHECK_SAME(half_size_rs(x), x / 2, x);
        CHECK_SAME(half_size_zig(x), x / 2, x);
    }
    puts("ok");
}
