#include "../c/questions.h"
#include "check.h"
int ref_seventh(int x), ref_smaller(int a, int b), ref_sum_ints(const int *a, int n);
unsigned ref_rotate(unsigned x), ref_load_big(const unsigned char *p);
float ref_sum_floats(const float *a, int n);
void ref_clear(int *a, int n);
int ref_gcd(int a, int b), ref_digit_sum(int n), ref_to_hundred(void), ref_up_to(int n), ref_is_larger(int x);
int ref_checked_late(const int *p), ref_paid_twice(const int *price, float *mean), ref_borrowed(int x);

static void numbers(int i, int a, int b)
{
    CHECK_SAME(seventh(a), ref_seventh(a), i);
    CHECK_SAME(smaller(a, b), ref_smaller(a, b), i);
    CHECK_SAME(rotate((unsigned)a), ref_rotate((unsigned)a), i);
    CHECK_SAME(load_big((const unsigned char *)&a), ref_load_big((const unsigned char *)&a), i);
    CHECK_SAME(checked_late(&a), ref_checked_late(&a), i);
    a = a & 0xffff, b = b & 0xffff;
    CHECK_SAME(gcd(a, b), ref_gcd(a, b), i);
    CHECK_SAME(digit_sum(a), ref_digit_sum(a), i);
    CHECK_SAME(is_larger(a), ref_is_larger(a), i);
    CHECK_SAME(borrowed(a), ref_borrowed(a), i);
}

static void arrays(int n)
{
    int a[100], cleared[100] = {0};
    float f[100], mean = 1;
    for (int i = 0; i < n; i++)
        a[i] = random_below(1000), f[i] = (float)random_below(1000) / 3;
    float sum = sum_floats(f, n), plain = ref_sum_floats(f, n);
    CHECK_BYTES(&sum, &plain, sizeof sum, n);
    CHECK_SAME(sum_ints(a, n), ref_sum_ints(a, n), n);
    CHECK_SAME(up_to(n), ref_up_to(n), n);
    clear(a, n);
    CHECK_BYTES(a, cleared, (size_t)n * sizeof *a, n);
    ref_clear(a, n);
    CHECK_SAME(paid_twice(&n, &mean), ref_paid_twice(&n, &mean), n);
}

int main(void)
{
    for (int i = 0; i < 10000; i++)
        numbers(i, (int)check_input(i), (int)check_input(i + 1));
    for (int n = 0; n < 100; n++)
        arrays(n);
    CHECK_SAME(to_hundred(), ref_to_hundred(), 0);
    puts("ok");
}
