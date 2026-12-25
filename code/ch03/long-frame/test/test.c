#include "check.h"
long report(long, long, long), ref_report(long, long, long);
void fill(char *, long);
long check(const char *, long, long);
void fill(char *text, long size)
{
    memset(text, 'x', (size_t)size);
}
long check(const char *text, long a, long b)
{
    return text[39] + a * 3 - b;
}

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        long a = random_below(100000), b = random_below(100000), c = random_below(100000);
        CHECK_SAME(report(a, b, c), ref_report(a, b, c), a);
    }
    puts("ok");
}
