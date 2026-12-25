#include <stdio.h>
long total(const int *reading, int n);

int main(void)
{
    static int reading[1000];
    for (int i = 0; i < 1000; i++)
        reading[i] = i;
    printf("%ld\n", total(reading, 1000));
}
