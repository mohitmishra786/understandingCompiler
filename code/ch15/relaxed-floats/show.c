#include <math.h>
#include <stdio.h>
#include <string.h>
float mean(const float *reading, int n);

int main(void)
{
    float reading[] = {20.5f, 21.0f, 0, 21.5f};
    unsigned broken = 0x7fc00000; /* the bits of NAN */
    memcpy(&reading[2], &broken, sizeof broken);
    printf("mean %g\n", (double)mean(reading, 4));
}
