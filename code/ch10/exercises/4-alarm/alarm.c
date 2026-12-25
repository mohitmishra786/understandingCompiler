/* Exercise 4: four sensors, and each one alone can cause the alarm. The function
 * asks one after the other and has a jump for each. The answers come at
 * random, so many of these jumps are guessed wrong. Write it without a
 * conditional jump. */
#include <stdbool.h>
struct sensors { bool smoke, button; int heat, water; };

bool alarm(const struct sensors *s)
{
    if (s->smoke)
        return true;
    if (s->button)
        return true;
    if (s->heat > 60)
        return true;
    return s->water > 10;
}
