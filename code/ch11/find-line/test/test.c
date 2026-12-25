#include "check.h"
long line_end(const char *, long), ref_line_end(const char *, long);
long line_end_plain(const char *, long), ref_line_end_plain(const char *, long);
size_t line_end_rs(const char *, size_t);

int main(void)
{
    for (int round = 0; round < 50000; round++) {
        char text[160];
        long n = round % 10 * 16;
        for (int i = 0; i < 160; i++)
            text[i] = random_below(60) ? (char)random_u32() : '\n';
        long want = ref_line_end_plain(text, n);
        CHECK_SAME(line_end_plain(text, n), want, n);
        CHECK_SAME(line_end(text, n), want, n);
        CHECK_SAME(ref_line_end(text, n), want, n);
        long odd = random_below(160);
        CHECK_SAME(line_end_rs(text, (size_t)odd), ref_line_end_plain(text, odd), odd);
    }
    puts("ok");
}
