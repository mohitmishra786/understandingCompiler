#include "check.h"
int shipping(int, int), ref_shipping(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int weight = random_below(1000) - 20, express = random_below(3);
        CHECK_SAME(shipping(weight, express), ref_shipping(weight, express), weight);
    }
    puts("ok");
}
