#include "check.h"
typedef uint32_t key(const uint32_t[3], const uint32_t[3]);
key line_key, ref_line_key;

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        uint32_t from[3] = {check_input(i), random_u32(), 5}, to[3] = {random_u32(), check_input(i), 1};
        CHECK_SAME(line_key(from, to), ref_line_key(from, to), i);
    }
    puts("ok");
}
