#include "check.h"
int one_after_another(int, int, int, int), ref_one_after_another(int, int, int, int);
int two_at_a_time(int, int, int, int), ref_two_at_a_time(int, int, int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        /* At most 200, so that the product of four fits into an int. */
        int v[4];
        for (int k = 0; k < 4; k++)
            v[k] = random_below(401) - 200;
        int want = ref_one_after_another(v[0], v[1], v[2], v[3]);
        CHECK_SAME(one_after_another(v[0], v[1], v[2], v[3]), want, i);
        CHECK_SAME(two_at_a_time(v[0], v[1], v[2], v[3]), want, i);
        CHECK_SAME(ref_two_at_a_time(v[0], v[1], v[2], v[3]), want, i);
    }
    puts("ok");
}
