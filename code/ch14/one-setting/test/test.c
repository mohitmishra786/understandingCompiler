#include "check.h"
extern int every;
long total(const int *reading, int n);

int main(void)
{
    static int reading[1000];
    for (int i = 0; i < 1000; i++)
        reading[i] = random_below(1000);
    for (every = 1; every < 9; every++) {
        long want = 0;
        for (int i = 0; i < 1000; i += every)
            want += reading[i];
        CHECK_SAME(total(reading, 1000), want, every);
    }
    puts("ok");
}
