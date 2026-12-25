#include "check.h"
#include <stdbool.h>
struct step { int left, right; };
int registers(const struct step *s, int n, int result);
enum { MOST = 24 };

/* The plain way: for each step, look at each value and search for a later use that counts. */
static bool wanted(const struct step *s, int n, int result, int value, int after)
{
    if (value == result)
        return true;
    for (int i = after + 1; i < n; i++)
        if ((s[i].left == value || s[i].right == value) && wanted(s, n, result, i, i))
            return true;
    return false;
}

int main(void)
{
    for (int t = 0; t < 3000; t++) {
        struct step s[MOST];
        int n = 1 + random_below(MOST), most = 0;
        for (int i = 0; i < n; i++)
            s[i] = (struct step){i < 4 ? -1 : i - 1 - random_below(4), i < 4 ? -1 : i - 1 - random_below(4)};
        for (int i = 0; i < n; i++) {
            int now = 0;
            for (int value = 0; value <= i; value++)
                now += wanted(s, n, n - 1, value, i);
            most = now > most ? now : most;
        }
        CHECK_SAME(registers(s, n, n - 1), most, t);
    }
    puts("ok");
}
