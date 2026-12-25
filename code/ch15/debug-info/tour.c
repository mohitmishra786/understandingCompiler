/* The way of a tour in steps of a grid. */
#include <stdio.h>
#include <stdlib.h>
struct stop { int x, y; };

static int distance(struct stop a, struct stop b)
{
    int east = abs(a.x - b.x);
    int north = abs(a.y - b.y);
    return east + north;
}

__attribute__((noinline)) int tour(const struct stop *s, int n)
{
    int way = 0;
    for (int i = 1; i < n; i++)
        way += distance(s[i - 1], s[i]);
    return way;
}

int main(int argc, char **argv)
{
    (void)argv;
    struct stop s[4];
    for (int i = 0; i < 4; i++)
        s[i] = (struct stop){3 * i * argc, i * i * argc};
    printf("%d\n", tour(s, 4));
}
