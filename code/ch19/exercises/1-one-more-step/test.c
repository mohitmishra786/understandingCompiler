#define _DEFAULT_SOURCE
#include "check.h"
#include "step.h"
#include <sys/mman.h>
enum { ROOM = 4096 };

static unsigned long expected(const struct step *s, int steps, unsigned long x)
{
    for (int i = 0; i < steps; i++) {
        unsigned long n = (unsigned long)s[i].number;
        x = s[i].op == '+' ? x + n : s[i].op == '-' ? x - n : s[i].op == '*' ? x * n : -x;
    }
    return x;
}

int main(void)
{
    for (int t = 0; t < 2000; t++) {
        struct step s[20];
        int steps = random_below(20);
        for (int i = 0; i < steps; i++)
            s[i] = (struct step){"+-*n"[random_below(4)], random_below(1000)};
        unsigned char *room = mmap(NULL, ROOM, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
        unsigned char *code = room + 16, *to = code; /* a sanitizer reads the bytes before a function */
        memcpy(to, "\x48\x89\xf8", 3), to += 3;
        for (int i = 0; i < steps; i++)
            to = step(to, s[i]);
        *to = 0xc3;
        mprotect(room, ROOM, PROT_READ | PROT_EXEC);
        unsigned long (*f)(unsigned long);
        memcpy(&f, &code, sizeof f);
        for (unsigned long x = 0; x < 50; x += 7)
            CHECK_SAME(f(x), expected(s, steps, x), t);
        munmap(room, ROOM);
    }
    puts("ok");
}
