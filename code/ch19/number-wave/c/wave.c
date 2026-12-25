#include "wave.h"

// ANCHOR: units
struct unit { int x, y, sum; }; /* two numbers to pass on, and a sum */
static struct unit u[MOST][MOST];
// ANCHOR_END: units

static int number(const int *m, int n, int row, int column)
{
    int inside = row >= 0 && row < n && column >= 0 && column < n;
    return inside ? m[row * n + column] : 0;
}

// ANCHOR: step
/* Each unit takes x from its left neighbor and y from the one above. */
static void step(const int *a, const int *b, int n, int t)
{
    for (int i = n - 1; i >= 0; i--)
        for (int j = n - 1; j >= 0; j--) {
            u[i][j].x = j ? u[i][j - 1].x : number(a, n, i, t - i);
            u[i][j].y = i ? u[i - 1][j].y : number(b, n, t - j, j);
            u[i][j].sum += u[i][j].x * u[i][j].y;
        }
}
// ANCHOR_END: step

/* c = a times b, for tables of n rows and n columns. Returns the steps. */
int multiply(const int *a, const int *b, int *c, int n)
{
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            u[i][j] = (struct unit){0, 0, 0};
    int t = 0;
    while (t < 3 * n - 2)
        step(a, b, n, t++);
    for (int i = 0; i < n; i++)
        for (int j = 0; j < n; j++)
            c[i * n + j] = u[i][j].sum;
    return t;
}
