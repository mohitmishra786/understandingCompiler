/* With twelve jumps the memory always contains the end of the last loop, and its
 * place tells how far this loop has come. That needs 2^12 counters. The price
 * is time to learn: each counter has to see its pattern twice. A processor has
 * to share its counters between all jumps of a program, so it cannot simply
 * make the memory longer and longer. */
#include <stdbool.h>
#include <string.h>
enum { LENGTH = 12, PATTERNS = 1 << LENGTH };

int wrong_guesses(const bool *jumped, int n)
{
    static unsigned char counters[PATTERNS];
    memset(counters, 0, sizeof counters);
    int wrong = 0;
    unsigned past = 0;
    for (int i = 0; i < n; i++) {
        unsigned char *c = &counters[past];
        wrong += (*c >= 2) != jumped[i];
        if (jumped[i])
            *c += *c < 3;
        else
            *c -= *c > 0;
        past = (past << 1 | jumped[i]) & (PATTERNS - 1);
    }
    return wrong;
}
