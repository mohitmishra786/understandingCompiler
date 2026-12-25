#include <stdio.h>
int tax(int cents);

__attribute__((noinline)) int price(int cents)
{
    return cents + tax(cents);
}

int main(void)
{
    puts("open");
    printf("%d\n", price(1000));
    printf("%d\n", price(2000));
}
