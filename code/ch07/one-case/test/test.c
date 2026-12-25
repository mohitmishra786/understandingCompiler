#include "check.h"
int taxi(int), any(int, int), ref_any(int, int);
int taxi_cpp(int), train_cpp(int), bus_cpp(int);
int taxi_rs(int), taxi_zig(int), any_zig(uint8_t, int);

int main(void)
{
    for (int i = 0; i < 300000; i++) {
        int km = (int)(check_input(i) % 1000000000u); /* no overflow in C */
        for (int v = 0; v < 3; v++) {
            CHECK_SAME(any(v, km), ref_any(v, km), km);
            CHECK_SAME(any_zig((uint8_t)v, km), ref_any(v, km), km);
        }
        CHECK_SAME(taxi(km), ref_any(2, km), km);
        CHECK_SAME(taxi_rs(km), ref_any(2, km), km);
        CHECK_SAME(taxi_zig(km), ref_any(2, km), km);
        int half = km / 4;
        CHECK_SAME(taxi_cpp(half), 2 * ref_any(2, half), half);
        CHECK_SAME(train_cpp(half), 2 * ref_any(1, half), half);
        CHECK_SAME(bus_cpp(half), 6, half);
    }
    puts("ok");
}
