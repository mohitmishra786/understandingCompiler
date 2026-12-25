/* Zero stays zero for ever: 0 / 2 is 0. */
#include <stdio.h>
unsigned until_one(unsigned n);

int main(void)
{
    printf("until_one(0) is %u\n", until_one(0));
}
