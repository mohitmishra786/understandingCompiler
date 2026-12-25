#include "check.h"
int slot(int), slot_safe(int), slot_rs(int), slot_zig(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int hash = (int)check_input(i);
        long long size = hash < 0 ? -(long long)hash : hash;
        CHECK_SAME(slot_safe(hash), size % 10, hash);
        if (hash == INT_MIN) /* slot has no meaning for this one */
            continue;
        CHECK_SAME(slot(hash), size % 10, hash);
        CHECK_SAME(slot_rs(hash), size % 10, hash);
        CHECK_SAME(slot_zig(hash), size % 10, hash);
    }
    puts("ok");
}
