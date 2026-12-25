/* All four questions may be asked every time, because the struct is there in any
 * case. So `|` can take the place of the jumps. A comparison gives 0 or 1, and a
 * bool is 0 or 1 as well. With `||` the compiler would have to stop at the first
 * "yes", at least in what the program can observe. */
#include <stdbool.h>
struct sensors { bool smoke, button; int heat, water; };

bool alarm(const struct sensors *s)
{
    return s->smoke | s->button | (s->heat > 60) | (s->water > 10);
}
