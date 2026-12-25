#include "guess.h"

// ANCHOR: last
int wrong_last(const char *jumps) /* guess what happened last time */
{
    int wrong = 0;
    char guess = 'y';
    for (; *jumps; jumps++) {
        wrong += *jumps != guess;
        guess = *jumps;
    }
    return wrong;
}
// ANCHOR_END: last

// ANCHOR: counter
/* 0 and 1 mean "no", 2 and 3 mean "yes" */
static int learn(int counter, bool jumped)
{
    if (jumped)
        return counter < 3 ? counter + 1 : 3;
    return counter > 0 ? counter - 1 : 0;
}

int wrong_counter(const char *jumps)
{
    int wrong = 0, counter = 2;
    for (; *jumps; jumps++) {
        bool jumped = *jumps == 'y';
        wrong += (counter >= 2) != jumped;
        counter = learn(counter, jumped);
    }
    return wrong;
}
// ANCHOR_END: counter

// ANCHOR: history
int wrong_history(const char *jumps)
{
    int wrong = 0, counters[16] = {0}; /* one for each recent past */
    unsigned past = 0; /* the last four jumps, one bit each */
    for (; *jumps; jumps++) {
        bool jumped = *jumps == 'y';
        wrong += (counters[past] >= 2) != jumped;
        counters[past] = learn(counters[past], jumped);
        past = (past << 1 | jumped) & 15;
    }
    return wrong;
}
// ANCHOR_END: history
