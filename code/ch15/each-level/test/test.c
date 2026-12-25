#include "check.h"
int sunny(const int *, int), ref_sunny(const int *, int);

int main(void)
{
    int minutes[100];
    for (int i = 0; i < 100000; i++) {
        int n = random_below(101);
        for (int k = 0; k < n; k++)
            minutes[k] = random_below(200);
        CHECK_SAME(sunny(minutes, n), ref_sunny(minutes, n), n);
    }
    puts("ok");
}
