#include "check.h"
int is_b(int i);

int main(void)
{
    for (int groups = 1; groups < 100; groups++) {
        long extra[2] = {0, 0};
        int count[2] = {0, 0};
        for (int i = 0; i < 4 * groups; i++) {
            int b = is_b(i) != 0;
            extra[b] += i; /* measurement i takes i units longer than the first */
            count[b]++;
        }
        CHECK_SAME(count[0], 2 * groups, groups);
        CHECK_SAME(count[1], 2 * groups, groups);
        CHECK_SAME(extra[0], extra[1], groups);
    }
    puts("ok");
}
