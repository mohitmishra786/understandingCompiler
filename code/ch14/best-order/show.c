/* The blocks of field_length, with the counts of count.c for plain.csv. */
#include <stdio.h>
#include "c/order.h"

static const char *const name[] = {"start", "quote?", "flip", "backslash?", "skip", "end?", "return", "next"};

// ANCHOR: steps
static const struct step steps[] = {
    {0, 1, 32000},  /* start: go to the first character */
    {1, 2, 3410},   /* quote? yes */
    {1, 3, 578940}, /* quote? no */
    {2, 7, 3410},
    {3, 4, 0},      /* backslash? yes */
    {3, 5, 578940}, /* backslash? no */
    {4, 7, 0},
    {5, 6, 32000},  /* end? yes */
    {5, 7, 546940}, /* end? no */
    {7, 1, 550350}, /* next character */
};
// ANCHOR_END: steps

static void show(const char *what, const int *order, long sum)
{
    printf("%s: %ld jumps\n ", what, sum);
    for (int i = 0; i < 8; i++)
        printf(" %s", name[order[i]]);
    puts("");
}

int main(void)
{
    const int source[] = {0, 1, 2, 3, 4, 5, 6, 7};
    const int n = sizeof steps / sizeof *steps;
    struct layout best = best_order(8, steps, n);
    show("as in the source", source, jumps(source, 8, steps, n));
    show("the best order", best.order, best.jumps);
}
