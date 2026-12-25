/* The program of exercise 4. Do not change it. */
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

__attribute__((noinline)) int check_code(long code)
{
    __asm__ volatile("" : : "r"(code));
    return code == 0;
}

int main(void)
{
    srand((unsigned)time(0));
    long code = 100000 + rand() % 900000;
    int ok = check_code(code);
    fprintf(stderr, "code %ld\n", code); /* check.sh compares with this line */
    return ok;
}
