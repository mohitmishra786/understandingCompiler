#include "check.h"
int smaller(int, int), ref_smaller(int, int), smaller_with_bits(int, int), smaller_cpp(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int a = (int)check_input(i), b = (int)check_input(i % 7 ? random_below(CHECK_EDGES) : CHECK_EDGES);
        int want = ref_smaller(a, b);
        CHECK_SAME(want <= a && want <= b && (want == a || want == b), 1, a);
        CHECK_SAME(smaller(a, b), want, a);
        CHECK_SAME(smaller_with_bits(a, b), want, a);
        CHECK_SAME(smaller_cpp(a, b), want, a);
        CHECK_SAME(smaller(a, a), a, a);
    }
    puts("ok");
}
