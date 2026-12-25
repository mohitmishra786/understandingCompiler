#include "check.h"
int parcel_price(int), ref_parcel_price(int);
int is_heavy(int), ref_is_heavy(int);

static int calls;
void ask_for_help(void) { calls++; }

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i) / 2;
        calls = 0;
        int price = parcel_price(x), first = calls;
        CHECK_SAME(price, ref_parcel_price(x), x);
        CHECK_SAME(first, calls - first, x);
        CHECK_SAME(is_heavy(x), ref_is_heavy(x), x);
    }
    puts("ok");
}
