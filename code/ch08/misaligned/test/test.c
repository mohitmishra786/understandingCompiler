#include "check.h"
uint64_t sum_words(const char *, long, long), ref_sum_words(const char *, long, long);

int main(void)
{
    static char bytes[4096];
    for (int i = 0; i < 4096; i++)
        bytes[i] = (char)random_u32();
    for (int i = 0; i < 20000; i++) {
        long start = random_below(64), step = random_below(65), n = random_below(60);
        CHECK_SAME(sum_words(bytes + start, n, step), ref_sum_words(bytes + start, n, step), i);
    }
    puts("ok");
}
