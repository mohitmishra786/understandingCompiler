#include "check.h"
#include "../c/calc.h"

/* The same machine with a loop. */
static long plain(const unsigned char *code)
{
    long value = 0;
    for (;;) {
        int step = *code++;
        if (step == STOP)
            return value;
        if (step == ADD)
            value += *code++;
        else
            value *= 2;
    }
}

int main(void)
{
    static unsigned char code[4000001];
    for (int i = 0; i < 20000; i++) {
        int n = 0;
        for (int k = random_below(60); k > 0; k--) {
            code[n++] = k % 3 ? ADD : TWICE;
            if (code[n - 1] == ADD)
                code[n++] = (unsigned char)random_u32();
        }
        code[n] = STOP;
        CHECK_SAME(calculate(code), plain(code), n);
    }
    /* Two million steps. With a frame for each the stack would be too small. */
    for (int k = 0; k < 4000000; k += 2) {
        code[k] = ADD;
        code[k + 1] = 1;
    }
    code[4000000] = STOP;
    CHECK_SAME(calculate(code), 2000000, 0);
    puts("ok");
}
