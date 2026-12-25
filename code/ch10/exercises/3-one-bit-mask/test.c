#include "check.h"
uint32_t marked_hours(const uint32_t *hours, const uint8_t *marked, int n);

int main(void)
{
    for (int round = 0; round < 2000; round++) {
        uint32_t hours[31], want = 0;
        uint8_t marked[31];
        for (int i = 0; i < 31; i++) {
            hours[i] = random_u32() % 25;
            marked[i] = random_u32() & 1;
            if (marked[i])
                want += hours[i];
        }
        CHECK_SAME(marked_hours(hours, marked, 31), want, round);
    }
    return 0;
}
