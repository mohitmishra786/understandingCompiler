/* Ten pieces for 0.1 each, paid exactly. Nothing should be left. */
#include <stdio.h>
double change(double pieces, double price, double paid);

int main(void)
{
    volatile double pieces = 10, price = 0.1;
    printf("%g\n", change(pieces, price, pieces * price));
}
