#include "check.h"
struct person { struct person *mother, *father; int age; };
long ages(const struct person *);

int main(void)
{
    static struct person all[127];
    long want = 0;
    for (int i = 0; i < 127; i++) {
        all[i].age = random_below(90);
        want += all[i].age;
        if (2 * i + 2 < 127) {
            all[i].mother = &all[2 * i + 1];
            all[i].father = &all[2 * i + 2];
        }
    }
    CHECK_SAME(ages(all), want, 0);
    CHECK_SAME(ages(NULL), 0, 1);
    puts("ok");
}
