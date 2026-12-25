#include "check.h"
float total(const float *, int), ref_total(const float *, int);
int first_empty(const int *, int), ref_first_empty(const int *, int), distance(const int *, int), ref_distance(const int *, int);
void levels(double *, int), ref_levels(double *, int);
double level(double x) { return x + 1; }

int main(void)
{
    for (int round = 0; round < 10000; round++) {
        float x[50];
        double y[50];
        int n = round % 50, seats[50], next[50], from = random_below(50);
        for (int i = 0; i < 50; i++) {
            x[i] = (float)random_u32() / 7, y[i] = i;
            seats[i] = random_below(20);
            next[i] = i ? random_below(i) : -1; /* always leads to the end */
        }
        float got = total(x, n), want = ref_total(x, n);
        CHECK_BYTES(&got, &want, sizeof got, n);
        CHECK_SAME(first_empty(seats, n), ref_first_empty(seats, n), n);
        CHECK_SAME(distance(next, from), ref_distance(next, from), from);
        levels(y, n), ref_levels(y, n);
        for (int i = 0; i < 50; i++)
            CHECK_SAME(y[i], i < n ? i + 2 : i, i);
    }
    puts("ok");
}
