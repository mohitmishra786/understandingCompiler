#include "check.h"
#include "../c/reading.h"
uint32_t ref_value_of(const struct reading *), value_rs(const struct reading *), others_rs(const struct reading *);

int main(void)
{
    static uint8_t bytes[7 * 9];
    CHECK_SAME(sizeof(struct reading), 7, 0);
    for (int i = 0; i < 200000; i++) {
        int k = i % 9;
        uint32_t value = check_input(i);
        struct reading r = {1, value, 2};
        memcpy(bytes + 7 * k, &r, 7);
        const struct reading *p = (const struct reading *)(bytes + 7 * k);
        CHECK_SAME(value_of(p), value, k);
        CHECK_SAME(ref_value_of(p), value, k);
        CHECK_SAME(value_rs(p), value, k);
        CHECK_SAME(others_rs(p), 3, k);
    }
    puts("ok");
}
