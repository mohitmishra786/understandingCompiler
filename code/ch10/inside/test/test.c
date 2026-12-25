#include "check.h"
#include "../c/inside.h"
bool ref_inside(const struct field *, int, int), ref_inside_all(const struct field *, int, int);

int main(void)
{
    const struct field f = {3, 9, 2, 5};
    for (int x = 0; x < 12; x++)
        for (int y = 0; y < 8; y++) {
            bool want = !(x < 3 || x > 8 || y < 2 || y > 4);
            CHECK_SAME(inside(&f, x, y), want, x);
            CHECK_SAME(inside_all(&f, x, y), want, x);
            CHECK_SAME(ref_inside(&f, x, y), want, x);
            CHECK_SAME(ref_inside_all(&f, x, y), want, x);
        }
    puts("ok");
}
