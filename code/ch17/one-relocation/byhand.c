/* The four bytes of the gap, from the two addresses. Usage: byhand PLACE TARGET */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
void patch_x86(unsigned char *gap, uint64_t place, uint64_t target);

int main(int argc, char **argv)
{
    if (argc < 3)
        return 1;
    unsigned char gap[4];
    patch_x86(gap, strtoull(argv[1], NULL, 16), strtoull(argv[2], NULL, 16));
    printf("%02x %02x %02x %02x\n", gap[0], gap[1], gap[2], gap[3]);
}
