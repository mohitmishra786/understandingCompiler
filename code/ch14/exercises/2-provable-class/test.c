#include "check.h"
int water(const void *, const int *, int);
const void *new_garden_pump(void);

int main(void)
{
    static const void *pump;
    const int minutes[] = {10, 0, 25, 7};
    pump = new_garden_pump();
    CHECK_SAME(water(pump, minutes, 4), 42 * 35, 0);
    CHECK_SAME(water(pump, minutes, 0), 0, 0);
}
