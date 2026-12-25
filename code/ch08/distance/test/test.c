#include "check.h"
#include "../c/walk.h"
const struct stop *ref_walk(const struct stop *s, long steps);

int main(void)
{
    static struct stop stops[97];
    for (int i = 0; i < 97; i++)
        stops[i].next = &stops[(i + 31) % 97];
    for (long n = 0; n < 1000; n++) {
        CHECK_SAME(walk(stops, n) - stops, n * 31 % 97, n);
        CHECK_SAME(ref_walk(stops, n) - stops, n * 31 % 97, n);
    }
    puts("ok");
}
