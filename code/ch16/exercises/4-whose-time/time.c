/* Exercise 4: the lines of folded stacks look like this:
 *
 *     main;visit;visit;compare 12
 *
 * total() returns the samples of all lines in which the function `name` appears. This is
 * the width of the function in a flame graph. The version below is wrong if a function
 * calls itself, and it also takes `visitor` for `visit`. */
#include <stdlib.h>
#include <string.h>

long total(const char *lines, const char *name)
{
    long sum = 0;
    for (const char *p = lines; (p = strstr(p, name)) != NULL; p++)
        sum += atol(strchr(p, ' '));
    return sum;
}
