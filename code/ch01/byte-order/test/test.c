#include "check.h"
unsigned char lowest_byte(const int *), ref_lowest_byte(const int *);
void store_number(int *), ref_store_number(int *);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        CHECK_SAME(lowest_byte(&x), ref_lowest_byte(&x), x);
        CHECK_SAME(lowest_byte(&x), x & 0xFF, x);
    }
    int a = 0, b = 0;
    store_number(&a);
    ref_store_number(&b);
    CHECK_SAME(a, b, 0);
    puts("ok");
}
