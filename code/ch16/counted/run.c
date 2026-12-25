/* Run one version 20,000 times. Usage: run old, or run new. */
#include <stdio.h>
#include <string.h>
#include "c/bill.h"
enum { ORDERS = 1000 };

int main(int argc, char **argv)
{
    static struct order o[ORDERS];
    for (int i = 0; i < ORDERS; i++)
        o[i] = (struct order){i % 7, i * 37 % 900, i * 131 % 4000};
    int (*version)(const struct order *, int) = argc > 1 && strcmp(argv[1], "new") == 0 ? bill_new : bill;
    unsigned all = 0;
    for (int r = 0; r < 20000; r++)
        all += (unsigned)version(o, ORDERS);
    printf("%u\n", all);
}
