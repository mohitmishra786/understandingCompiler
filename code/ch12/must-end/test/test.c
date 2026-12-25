#include "check.h"
unsigned until_one(unsigned), until_one_cpp(unsigned), until_one_rs(unsigned);

int main(void)
{
    for (unsigned n = 1; n < 100000; n++) {
        CHECK_SAME(until_one(n), 1, n);
        CHECK_SAME(until_one_cpp(n), 1, n);
        CHECK_SAME(until_one_rs(n), 1, n);
    }
    puts("ok");
}
