/* Exercise 2: a counter for each pattern of the last four jumps cannot learn a
 * loop of 12 rounds. In the middle of the loop the last four jumps were all
 * taken, and just before the end as well. Give it a longer memory. */
#include <stdbool.h>
#include <string.h>

int wrong_guesses(const bool *jumped, int n)
{
    static unsigned char counters[16];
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
        past = (past << 1 | jumped[i]) & 15;
    }
    return wrong;
}
