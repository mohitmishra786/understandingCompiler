#include "check.h"
unsigned next_place(unsigned, unsigned);

int main(void)
{
    for (unsigned n = 1; n < 300; n++)
        for (unsigned i = 0; i < n; i++)
            CHECK_SAME(next_place(i, n), i == n - 1 ? 0 : i + 1, i);
    CHECK_SAME(next_place(4294967293u, 4294967295u), 4294967294u, 0);
    return 0;
}
