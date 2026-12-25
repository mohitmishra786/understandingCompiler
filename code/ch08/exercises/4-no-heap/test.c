#include "check.h"
int median5(const int *x);

int main(void)
{
    for (int i = 0; i < 100000; i++) {
        int x[5];
        for (int k = 0; k < 5; k++)
            x[k] = i % 2 ? random_below(4) : (int)random_u32();
        int middle = median5(x), less = 0, more = 0, equal = 0;
        for (int k = 0; k < 5; k++) {
            less += x[k] < middle;
            more += x[k] > middle;
            equal += x[k] == middle;
        }
        CHECK_SAME(less <= 2 && more <= 2 && equal > 0, 1, i);
    }
    return 0;
}
