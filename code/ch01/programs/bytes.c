#include <stdio.h>

int main(void)
{
    int number = 0x12345678;
    const unsigned char *bytes = (const unsigned char *)&number;
    for (int i = 0; i < 4; i++)
        printf("byte %d: %02x\n", i, bytes[i]);
}
