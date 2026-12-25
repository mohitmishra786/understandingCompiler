#include <math.h>
double level(double x); /* in another file */

// ANCHOR: loops
float total(const float *x, int n)
{
    float sum = 0;
    for (int i = 0; i < n; i++)
        sum += x[i];
    return sum;
}

int first_empty(const int *seats, int n)
{
    for (int i = 0; i < n; i++)
        if (seats[i] == 0)
            return i;
    return -1;
}

void levels(double *x, int n)
{
    for (int i = 0; i < n; i++)
        x[i] = level(x[i]);
}
// ANCHOR_END: loops

// ANCHOR: chain
int distance(const int *next, int from)
{
    int steps = 0;
    while (from >= 0) {
        from = next[from];
        steps++;
    }
    return steps;
}
// ANCHOR_END: chain
