/* A program that brings its own rate. */
#include <stdio.h>
int total(int a, int b);
int total_inside(int a, int b);

int rate(int cents)
{
    return cents * 7 / 100;
}

int main(void)
{
    printf("%d %d\n", total(1000, 1000), total_inside(1000, 1000));
}
