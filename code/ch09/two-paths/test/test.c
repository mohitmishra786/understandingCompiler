#include <stdbool.h>
#include "check.h"
int pages(int), ref_pages(int), margin(int), ref_margin(int), pages_rs(bool);

int main(void)
{
    for (int wide = -3; wide < 4; wide++) {
        CHECK_SAME(pages(wide), wide ? 30 : 20, wide);
        CHECK_SAME(ref_pages(wide), wide ? 30 : 20, wide);
        CHECK_SAME(pages_rs(wide != 0), wide ? 30 : 20, wide);
        CHECK_SAME(margin(wide), 20, wide);
        CHECK_SAME(ref_margin(wide), 20, wide);
    }
    puts("ok");
}
