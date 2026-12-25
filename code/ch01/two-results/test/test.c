#include "check.h"
struct share { long each, rest; };
struct three { long first, second, third; };
struct share share_out(long, long), ref_share_out(long, long), share_out_rs(long, long);
struct three count_up(long), ref_count_up(long);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        long a = (int)check_input(i), b = 1 + random_below(1000);
        struct share want = ref_share_out(a, b), got = share_out(a, b), rust = share_out_rs(a, b);
        CHECK_BYTES(&got, &want, sizeof got, a);
        CHECK_BYTES(&rust, &want, sizeof got, a);
        struct three x = count_up(a), y = ref_count_up(a);
        CHECK_BYTES(&x, &y, sizeof x, a);
    }
    puts("ok");
}
