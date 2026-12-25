#include "check.h"
uint32_t eight_plain(const char *), ref_eight_plain(const char *), eight_digits(const char *), ref_eight_digits(const char *);

int main(void)
{
    if (!__builtin_cpu_supports("sse4.1")) {
        puts("skipped, no SSE4.1");
        return 0;
    }
    for (int i = 0; i < 1000000; i++) {
        char text[16];
        uint32_t want = check_input(i) % 100000000;
        snprintf(text, sizeof text, "%08u", (unsigned)want);
        CHECK_SAME(eight_plain(text), want, want);
        CHECK_SAME(ref_eight_plain(text), want, want);
        CHECK_SAME(eight_digits(text), want, want);
        CHECK_SAME(ref_eight_digits(text), want, want);
    }
    puts("ok");
}
