#include "check.h"
long total(long), ref_total(long);
int twice_the_sensor(void), ref_twice_the_sensor(void);

static int sensor;
long tax(long price) { return price / 4; }
void read_sensor(int *result) { *result = sensor; }

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        long price = (int)check_input(i);
        sensor = (int)price / 4;
        CHECK_SAME(total(price), ref_total(price), price);
        CHECK_SAME(twice_the_sensor(), ref_twice_the_sensor(), price);
    }
    puts("ok");
}
