/* Only one of the three functions of the library is needed. */
#include <stdio.h>
int tax(int cents);

int main(void)
{
    printf("%d\n", tax(1000));
}
