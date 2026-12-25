/* The program of exercise 4. Do not change it: only flags.txt counts. */
#include <stdio.h>
struct job { struct job *next; int minutes; };

__attribute__((noinline)) static int wait(const struct job *j)
{
    return j ? j->minutes + wait(j->next) * 2 % 1000 : 0;
}

int main(void)
{
    struct job c = {0, 5}, b = {&c, 10}, a = {&b, 20};
    printf("%d\n", wait(&a));
}
