#include "check.h"
unsigned key_of(const unsigned char *, long), ref_key_of(const unsigned char *, long);

int main(void)
{
    static unsigned char x[500];
    CHECK_SAME(key_of((const unsigned char *)"a b", 3), (31 + 'a') * 31 + 'b', 0);
    for (int round = 0; round < 500; round++) {
        for (int i = 0; i < 500; i++)
            x[i] = random_below(3) ? ' ' : (unsigned char)random_u32();
        CHECK_SAME(key_of(x, round), ref_key_of(x, round), round);
    }
    puts("ok");
}
