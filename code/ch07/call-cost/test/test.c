#include "check.h"
int clip(int), ref_clip(int);
long total_far(const int *, long), ref_total_far(const int *, long);
long total_near(const int *, long);

int main(void)
{
    int x[50];
    for (int i = 0; i < CHECK_EDGES + 20000; i++) {
        int points = (int)check_input(i);
        CHECK_SAME(clip(points), ref_clip(points), i);
        long n = random_below(51);
        for (int k = 0; k < 50; k++)
            x[k] = (int)check_input(random_below(3 * CHECK_EDGES));
        long want = ref_total_far(x, n);
        CHECK_SAME(total_far(x, n), want, n);
        CHECK_SAME(total_near(x, n), want, n);
    }
    puts("ok");
}
