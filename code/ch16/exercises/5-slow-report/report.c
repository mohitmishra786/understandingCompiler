/* Exercise 5: the report of 20,000 sales is slow. Find the function that takes the time,
 * for example with `perf record` or with hot-spot/README.md, and make it faster. The output
 * must stay the same. The test counts instructions, and allows 20 million. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
enum { SALES = 20000 };
static int cents[SALES];
static char text[SALES * 16];

void read_sales(int n)
{
    unsigned x = 7;
    for (int i = 0; i < n; i++) {
        x = x * 1664525 + 1013904223;
        cents[i] = (int)(x >> 16) % 5000 + 1;
    }
}

void add_line(int amount)
{
    char line[16];
    sprintf(line, "%d.%02d\n", amount / 100, amount % 100);
    strcat(text, line);
}

long sum(int n)
{
    long all = 0;
    for (int i = 0; i < n; i++)
        all += cents[i];
    return all;
}

int main(void)
{
    read_sales(SALES);
    for (int i = 0; i < SALES; i++)
        add_line(cents[i]);
    fputs(text, stdout);
    printf("sum %ld\n", sum(SALES));
}
