/* Exercise 2: C++ writes the types of the arguments into the name of a function. For a plain
 * function on Linux the name is
 *
 *     _Z, the length of the name, the name, one letter for each argument
 *
 * with i for int, d for double, c for char. A function without arguments has the letter v.
 * So area(int, int) is _Z4areaii. `types` has the letters, and may be empty. */
#include <stdio.h>

void linker_name(char *out, const char *name, const char *types)
{
    sprintf(out, "_Z%s%s", name, types);
}
