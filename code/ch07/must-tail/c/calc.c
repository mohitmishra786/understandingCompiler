#include "calc.h"

// ANCHOR: next
typedef long step(const unsigned char *code, long value);
static step add, twice, stop;
static step *const steps[] = {stop, add, twice};

#define NEXT(code, value) \
    __attribute__((musttail)) return steps[*(code)]((code) + 1, value)
// ANCHOR_END: next

// ANCHOR: steps
static long add(const unsigned char *code, long value)
{
    value += *code; /* the byte behind the step is its number */
    NEXT(code + 1, value);
}

static long twice(const unsigned char *code, long value)
{
    NEXT(code, 2 * value);
}

static long stop(const unsigned char *code, long value)
{
    (void)code;
    return value;
}
// ANCHOR_END: steps

/* This one has another list of parameters, so its call is an ordinary one. */
long calculate(const unsigned char *code)
{
    return steps[*code](code + 1, 0);
}
