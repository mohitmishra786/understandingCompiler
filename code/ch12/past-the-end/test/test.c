#include "check.h"
_Bool fits(const char *start, size_t len, const char *end);

int main(void)
{
    static char message[100];
    for (int from = 0; from <= 100; from++)
        for (size_t len = 0; len < 200; len++)
            CHECK_SAME(fits(message + from, len, message + 100), from + len <= 100, len);
    CHECK_SAME(fits(message, SIZE_MAX, message + 100), 0, -1);
    CHECK_SAME(fits(message, SIZE_MAX / 2 + 1, message + 100), 0, -1);
    puts("ok");
}
