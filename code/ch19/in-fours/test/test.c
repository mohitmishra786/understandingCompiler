#include "check.h"
int dot_bytes(const unsigned char *x, const signed char *w, long n);
int ref_dot_bytes(const unsigned char *x, const signed char *w, long n);

int main(void)
{
    static unsigned char x[1000];
    static signed char w[1000];
    for (int round = 0; round < 300; round++) {
        for (int i = 0; i < 1000; i++) {
            x[i] = round ? (unsigned char)random_u32() : 255;
            w[i] = round ? (signed char)(random_below(256) - 128) : -128;
        }
        for (int n = 0; n < 200; n++)
            CHECK_SAME(dot_bytes(x + round % 7, w, n), ref_dot_bytes(x + round % 7, w, n), n);
        CHECK_SAME(dot_bytes(x, w, 1000), ref_dot_bytes(x, w, 1000), 1000);
    }
    puts("ok");
}
