#include "check.h"
void measure(int rounds);
int work(int n);
static int calls;

int work(int n)
{
    calls += n == 1000;
    return n;
}

int main(void)
{
    for (int rounds = 0; rounds < 50; rounds++) {
        calls = 0;
        measure(rounds);
        CHECK_SAME(calls, rounds, rounds);
    }
    puts("ok");
}
