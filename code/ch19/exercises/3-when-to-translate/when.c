/* Exercise 3: before each call you decide whether to translate the function now. `calls` is the
 * number of calls so far. One call costs `slow` before the translation and `fast` after it, and
 * the translation costs `make`. Nobody tells you how many calls will come.
 *
 * Find a rule that never costs more than about twice the best that somebody could do who knows
 * the future. */
#include <stdbool.h>

bool translate_now(long calls, long slow, long fast, long make)
{
    (void)calls, (void)slow, (void)fast, (void)make;
    return true;
}
