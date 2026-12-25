#include "../c/recipe.h"
#include "check.h"
#include <sys/mman.h>

int main(void)
{
    for (int t = 0; t < 2000; t++) {
        struct step s[50];
        int steps = random_below(50);
        for (int i = 0; i < steps; i++)
            s[i] = (struct step){"+-*"[random_below(3)], i % 7 ? random_below(1000) : random_below(2000000000)};
        unsigned char *code = room();
        recipe *f = allow(code, translate(s, steps, code));
        for (unsigned long x = 0; x < 100; x += 7)
            CHECK_SAME(f(x), interpret(s, steps, x), t);
        munmap(code, ROOM);
    }
    puts("ok");
}
