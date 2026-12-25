#include "check.h"
int minus(int, int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int a = (int)check_input(i), b = (int)check_input((i * 7) % 4001);
        long long d = (long long)a - b;
        CHECK_SAME(minus(a, b), d > INT_MAX ? INT_MAX : d < INT_MIN ? INT_MIN : d, a);
    }
    return 0;
}
