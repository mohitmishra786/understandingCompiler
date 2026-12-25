#include "check.h"
long commas(const char *text, long n);

int main(void)
{
    static char text[16384];
    for (int round = 0; round < 300; round++) {
        long n = round < 100 ? round * 16 : random_below(1025) * 16, want = 0;
        for (long i = 0; i < n; i++) {
            text[i] = round % 3 == 0 || random_below(3) == 0 ? ',' : 'x';
            want += text[i] == ',';
        }
        CHECK_SAME(commas(text, n), want, n);
    }
    return 0;
}
