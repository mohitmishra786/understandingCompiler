#include "check.h"
#include <stdbool.h>
int less_signed(int, int), ref_less_signed(int, int);
int less_unsigned(unsigned, unsigned), ref_less_unsigned(unsigned, unsigned);
bool less_signed_rs(int, int), less_unsigned_rs(unsigned, unsigned);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t a = check_input(i), b = check_edges[i % CHECK_EDGES];
        CHECK_SAME(less_signed((int)a, (int)b), ref_less_signed((int)a, (int)b), a);
        CHECK_SAME(less_signed_rs((int)a, (int)b), ref_less_signed((int)a, (int)b), a);
        CHECK_SAME(less_unsigned(a, b), ref_less_unsigned(a, b), a);
        CHECK_SAME(less_unsigned_rs(a, b), ref_less_unsigned(a, b), a);
    }
    puts("ok");
}
