/* 48 f7 d8 is `neg rax`. No number follows, so this case returns early. The common mistake is to
 * let the four bytes of the number follow anyway: the processor takes them for instructions. */
#include "step.h"
#include <string.h>

static unsigned char *put(unsigned char *to, const char *bytes, int n)
{
    memcpy(to, bytes, (size_t)n);
    return to + n;
}

unsigned char *step(unsigned char *to, struct step s)
{
    if (s.op == 'n')
        return put(to, "\x48\xf7\xd8", 3); /* neg rax */
    if (s.op == '+')
        to = put(to, "\x48\x05", 2); /* add rax, number */
    else if (s.op == '-')
        to = put(to, "\x48\x2d", 2); /* sub rax, number */
    else
        to = put(to, "\x48\x69\xc0", 3); /* imul rax, rax, number */
    return put(to, (const char *)&s.number, 4);
}
