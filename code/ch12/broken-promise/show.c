/* Divide a row by its own first number, in three ways. */
#include <stdio.h>
void divide(float *row, const float *by, int n);
void divide_plain(float *row, const float *by, int n);
void divide_value(float *row, float by, int n);

static void print(const char *name, const float *x)
{
    printf("%-9s %g %g %g %g\n", name, x[0], x[1], x[2], x[3]);
}

int main(void)
{
    float a[] = {4, 8, 12, 16}, b[] = {4, 8, 12, 16}, c[] = {4, 8, 12, 16};
    divide(a, a, 4), divide_plain(b, b, 4), divide_value(c, c[0], 4);
    print("restrict", a), print("plain", b), print("by value", c);
}
