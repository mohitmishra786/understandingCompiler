#include "check.h"
long commas(const char *, long), ref_commas(const char *, long);
size_t commas_rs(const char *, size_t), commas_zig(const char *, size_t);

int main(void)
{
    static char text[2000];
    for (int round = 0; round < 5000; round++) {
        long n = random_below(sizeof text), want = 0;
        for (long i = 0; i < n; i++) {
            text[i] = round % 3 ? (char)(random_u32() % 4 ? 'x' : ',') : ',';
            want += text[i] == ',';
        }
        CHECK_SAME(commas(text, n), want, n);
        CHECK_SAME(ref_commas(text, n), want, n);
        CHECK_SAME(commas_rs(text, (size_t)n), want, n);
        CHECK_SAME(commas_zig(text, (size_t)n), want, n);
    }
    puts("ok");
}
