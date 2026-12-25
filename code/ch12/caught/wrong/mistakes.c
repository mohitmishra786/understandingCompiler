/* Six mistakes. Each one is made with the right arguments only. */
#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int price[4] = {3, 5, 8, 9};

// ANCHOR: mistakes
static int make(char mistake, int n)
{
    int bonus, *box;
    switch (mistake) {
    case 'o': return INT_MAX - 5 + n;                /* overflow */
    case 'i': return price[n];                       /* index */
    case 's': return 1 << n;                         /* shift */
    case 'f': box = malloc(4), free(box); return *box + n; /* freed */
    case 'n': return memcpy(NULL, price, (size_t)n) == NULL; /* null */
    default:
        if (n > 10)
            bonus = 500;
        return bonus > 100;                          /* never set */
    }
}
// ANCHOR_END: mistakes

int main(int argc, char **argv)
{
    if (argc != 3)
        return 2;
    printf("%d\n", make(argv[1][0], atoi(argv[2])));
}
