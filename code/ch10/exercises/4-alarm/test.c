#include <stdbool.h>
#include "check.h"
struct sensors { bool smoke, button; int heat, water; };
bool alarm(const struct sensors *s);

int main(void)
{
    for (int smoke = 0; smoke < 2; smoke++)
        for (int button = 0; button < 2; button++)
            for (int heat = 59; heat < 63; heat++)
                for (int water = 9; water < 13; water++) {
                    struct sensors s = {smoke, button, heat, water};
                    bool want = smoke + button + (heat > 60) + (water > 10) > 0;
                    CHECK_SAME(alarm(&s), want, heat);
                }
    return 0;
}
