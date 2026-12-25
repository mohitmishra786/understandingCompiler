#include "check.h"
unsigned down(const int *, unsigned, int), ref_down(const int *, unsigned, int);

int main(void)
{
    static int node[256];
    for (int i = 1; i < 256; i++)
        node[i] = random_below(1000);
    for (int x = -1; x < 1001; x++) {
        unsigned leaf = down(node, 256, x);
        CHECK_SAME(leaf, ref_down(node, 256, x), x);
        CHECK_SAME(leaf >= 256 && leaf < 512, 1, x);
    }
    puts("ok");
}
