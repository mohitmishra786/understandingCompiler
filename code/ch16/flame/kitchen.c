/* Two meals. Both need the pan, and one of them much longer. */
#include <stdio.h>
#include <stdlib.h>
#define KEEP __attribute__((noinline))
static volatile unsigned pot = 1;

KEEP void stir(int n)
{
    unsigned x = pot;
    for (int i = 0; i < n; i++)
        x = x * 1664525 + 1013904223;
    pot = x;
}

KEEP void fry(int n)
{
    for (int i = 0; i < n; i++)
        stir(200);
    pot += 1;
}

KEEP void cut(int n)
{
    unsigned x = pot;
    for (int i = 0; i < n; i++)
        x = x / 3 + (unsigned)i * 77;
    pot = x;
}

KEEP void lunch(void)
{
    cut(3000);
    fry(10);
    pot += 1;
}

KEEP void dinner(void)
{
    cut(500);
    fry(60);
    pot += 1;
}

int main(int argc, char **argv)
{
    for (int day = argc > 1 ? atoi(argv[1]) : 1; day > 0; day--) {
        lunch();
        dinner();
    }
    puts("done");
}
