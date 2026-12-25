#include "check.h"
int call_five(int), ref_call_five(int);

int five(int a, int b, int c, int d, int e)
{
    return a % 1000 * 16 + b * 8 + c * 4 + d * 2 + e;
}

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int x = (int)check_input(i);
        CHECK_SAME(call_five(x), ref_call_five(x), x);
    }
    puts("ok");
}
