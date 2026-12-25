/* A shop reads its orders, looks up each article, and writes a line for the customer. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define KEEP __attribute__((noinline))
enum { ARTICLES = 400, ORDERS = 20000 };
struct article { char code[12]; int price; };
static struct article shelf[ARTICLES];
static char orders[ORDERS][32];

// ANCHOR: find
KEEP const struct article *find(const char *code)
{
    for (int i = 0; i < ARTICLES; i++)
        if (strcmp(shelf[i].code, code) == 0)
            return &shelf[i];
    return NULL;
}
// ANCHOR_END: find

KEEP int read_order(const char *line, char *code)
{
    int n = 0;
    while (line[n] != ' ')
        code[n] = line[n], n++;
    code[n] = '\0';
    return atoi(line + n);
}

KEEP int write_line(char *out, const struct article *a, int pieces)
{
    return sprintf(out, "%-12s %4d x %6.2f = %8.2f\n", a->code, pieces, a->price / 100.0,
                   pieces * a->price / 100.0);
}

KEEP unsigned checksum(const char *text, int n)
{
    unsigned sum = 0;
    for (int i = 0; i < n; i++)
        sum = sum * 31 + (unsigned char)text[i];
    return sum;
}

int main(int argc, char **argv)
{
    for (int i = 0; i < ARTICLES; i++) {
        sprintf(shelf[i].code, "ART-%05d", i * 7919 % 100000);
        shelf[i].price = 100 + i * 13 % 9000;
    }
    for (int i = 0; i < ORDERS; i++)
        sprintf(orders[i], "%s %d", shelf[i * 31 % ARTICLES].code, 1 + i % 9);
    unsigned sum = 0;
    for (int day = argc > 1 ? atoi(argv[1]) : 1; day > 0; day--)
        for (int i = 0; i < ORDERS; i++) {
            char code[32], line[100];
            int pieces = read_order(orders[i], code);
            int n = write_line(line, find(code), pieces);
            sum += checksum(line, n);
        }
    printf("%u\n", sum);
}
