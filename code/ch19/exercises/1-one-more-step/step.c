/* Exercise 1: teach the translator a new step. `n` replaces x by -x, and has no number.
 *
 * The instruction is `neg rax`. Write it into a file, let `as` translate it, and look at the
 * bytes with `objdump -d`. This exercise needs an x86-64 processor. */
#include "step.h"
#include <string.h>

static unsigned char *put(unsigned char *to, const char *bytes, int n)
{
    memcpy(to, bytes, (size_t)n);
    return to + n;
}

unsigned char *step(unsigned char *to, struct step s)
{
    if (s.op == '+')
        to = put(to, "\x48\x05", 2); /* add rax, number */
    else if (s.op == '-')
        to = put(to, "\x48\x2d", 2); /* sub rax, number */
    else
        to = put(to, "\x48\x69\xc0", 3); /* imul rax, rax, number */
    return put(to, (const char *)&s.number, 4);
}
