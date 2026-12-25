/* Print the steps of the count for one number of 8 bits. */
#include <stdio.h>

static void show(const char *name, unsigned x, int group)
{
    printf("%-8s", name);
    for (int i = 7; i >= 0; i--)
        printf("%u%s", x >> i & 1, i && i % group == 0 ? " " : "");
    printf("   ");
    for (int i = 8 - group; i >= 0; i -= group)
        printf(" %u", x >> i & ((1u << group) - 1));
    putchar('\n');
}

int main(void)
{
    unsigned x = 0xB7;
    show("bits", x, 1);
    x = (x & 0x55) + (x >> 1 & 0x55);
    show("pairs", x, 2);
    x = (x & 0x33) + (x >> 2 & 0x33);
    show("fours", x, 4);
    x = (x & 0x0F) + (x >> 4);
    show("eight", x, 8);
}
