#include "check.h"
long from_int(int), ref_from_int(int);
int64_t from_int_rs(int32_t);
unsigned long from_unsigned(unsigned), ref_from_unsigned(unsigned);
uint64_t from_unsigned_rs(uint32_t);
int from_signed_byte(signed char), ref_from_signed_byte(signed char);
int from_byte(unsigned char), ref_from_byte(unsigned char);
int low_half(long), ref_low_half(long);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t x = check_input(i);
        CHECK_SAME(from_int((int)x), ref_from_int((int)x), x);
        CHECK_SAME(from_int_rs((int)x), ref_from_int((int)x), x);
        CHECK_SAME(from_unsigned(x), ref_from_unsigned(x), x);
        CHECK_SAME(from_unsigned_rs(x), ref_from_unsigned(x), x);
        CHECK_SAME(from_signed_byte((signed char)x), ref_from_signed_byte((signed char)x), x);
        CHECK_SAME(from_byte((unsigned char)x), ref_from_byte((unsigned char)x), x);
        long wide = (long)random_u64();
        CHECK_SAME(low_half(wide), ref_low_half(wide), wide);
    }
    puts("ok");
}
