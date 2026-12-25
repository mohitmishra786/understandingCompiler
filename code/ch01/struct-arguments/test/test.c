#include "check.h"
struct point { double x, y; };
struct reading { long sensor, time, value; };
double weighted_distance(struct point, struct point, double);
double ref_weighted_distance(struct point, struct point, double);
long seventh(long, long, long, long, long, long, long);
long ref_seventh(long, long, long, long, long, long, long);
long value_of(struct reading), ref_value_of(struct reading);

static double some(void) { return random_below(2001) - 1000; }

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        struct point a = {some(), some()}, b = {some(), some()};
        double w = some();
        /* Whole numbers, so every step is exact. */
        double got = weighted_distance(a, b, w), want = ref_weighted_distance(a, b, w);
        CHECK_BYTES(&got, &want, sizeof got, i);
        long v[7];
        for (int k = 0; k < 7; k++)
            v[k] = (int)random_u32();
        CHECK_SAME(seventh(v[0], v[1], v[2], v[3], v[4], v[5], v[6]),
                   ref_seventh(v[0], v[1], v[2], v[3], v[4], v[5], v[6]), i);
        struct reading r = {v[0], v[1], v[2]};
        CHECK_SAME(value_of(r), ref_value_of(r), i);
    }
    puts("ok");
}
