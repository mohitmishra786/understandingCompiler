/* One question to a compiler in each function. table.py reads the answers in the listings. */
#include "questions.h"
#include <stdlib.h>

int seventh(int x) { return x / 7; }
int smaller(int a, int b) { return a < b ? a : b; }
unsigned rotate(unsigned x) { return x << 7 | x >> 25; }

unsigned load_big(const unsigned char *p)
{
    return (unsigned)p[0] << 24 | (unsigned)p[1] << 16 | (unsigned)p[2] << 8 | p[3];
}

int sum_ints(const int *a, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

float sum_floats(const float *a, int n)
{
    float sum = 0;
    for (int i = 0; i < n; i++)
        sum += a[i];
    return sum;
}

void clear(int *a, int n)
{
    for (int i = 0; i < n; i++)
        a[i] = 0;
}

int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
int digit_sum(int n) { return n < 10 ? n : n % 10 + digit_sum(n / 10); }

int to_hundred(void)
{
    int sum = 0;
    for (int i = 1; i <= 100; i++)
        sum += i;
    return sum;
}

int up_to(int n)
{
    int sum = 0;
    for (int i = 1; i <= n; i++)
        sum += i;
    return sum;
}

int is_larger(int x) { return x + 1 > x; }

int checked_late(const int *p)
{
    int x = *p;
    return p == NULL ? -1 : x;
}

int paid_twice(const int *price, float *mean)
{
    int first = *price;
    *mean = 0;
    return first + *price;
}

int borrowed(int x)
{
    int *p = malloc(sizeof *p);
    if (p == NULL)
        return 2 * x;
    *p = x;
    int y = *p + x;
    free(p);
    return y;
}
