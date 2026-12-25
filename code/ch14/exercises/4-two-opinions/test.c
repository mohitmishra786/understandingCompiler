#include "check.h"
int percent_full(void);
void drain(double);

int main(void)
{
    CHECK_SAME(percent_full(), 36, 0);
    drain(22.5);
    CHECK_SAME(percent_full(), 25, 1);
}
