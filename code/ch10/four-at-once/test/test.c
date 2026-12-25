#include "check.h"
void limit_one(int *, long, int), ref_limit_one(int *, long, int), limit_four(int *, long, int), ref_limit_four(int *, long, int);

int main(void)
{
    void (*const all[])(int *, long, int) = {limit_one, ref_limit_one, limit_four, ref_limit_four};
    for (int round = 0; round < 1000; round++) {
        int x[64], y[64], most = (int)check_input(round);
        for (int i = 0; i < 64; i++)
            x[i] = (int)random_u32();
        for (int k = 0; k < 4; k++) {
            memcpy(y, x, sizeof y);
            all[k](y, 64, most);
            for (int i = 0; i < 64; i++)
                CHECK_SAME(y[i], x[i] > most ? most : x[i], k);
        }
    }
    puts("ok");
}
