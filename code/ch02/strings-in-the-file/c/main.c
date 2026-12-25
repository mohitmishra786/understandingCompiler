#include <stdio.h>
const char *state_text(int ready);
double average(double a, double b);

int show(void);
int show(void)
{
    return printf("%s, %s, %.1f\n", state_text(1), state_text(0), average(1, 2));
}
