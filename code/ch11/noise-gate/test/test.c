#include "check.h"
typedef void function(int *, long, int);
function gate, ref_gate, gate_always, ref_gate_always;

int main(void)
{
    function *all[] = {gate, ref_gate, gate_always, ref_gate_always};
    for (int round = 0; round < 20000; round++) {
        int x[40], want[40], quiet = (int)check_input(round % 1000);
        long n = round % 40;
        for (int i = 0; i < 40; i++) {
            x[i] = (int)random_u32();
            want[i] = i < n && x[i] < quiet ? x[i] / 4 : x[i];
        }
        all[round % 4](x, n, quiet);
        CHECK_BYTES(x, want, sizeof x, n);
    }
    puts("ok");
}
