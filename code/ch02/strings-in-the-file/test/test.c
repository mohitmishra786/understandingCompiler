#include "check.h"
const char *state_text(int), *ref_state_text(int);
double average(double, double), ref_average(double, double);
int show(void);

int main(void)
{
    for (int i = -2; i <= 2; i++)
        if (strcmp(state_text(i), ref_state_text(i)) != 0)
            return 1;
    for (int i = 0; i < CHECK_RANDOM; i++) {
        double a = (double)random_u64() / 1e9, b = (double)check_input(i);
        double got = average(a, b), want = ref_average(a, b);
        CHECK_BYTES(&got, &want, sizeof got, i);
    }
    return show() == 0;
}
