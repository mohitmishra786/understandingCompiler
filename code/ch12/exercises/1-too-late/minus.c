#include <limits.h>
/* Exercise 1: subtract. A result that does not fit into an int should become
 * the closest int, INT_MAX or INT_MIN. The function subtracts first and looks
 * at the result afterwards. Find out why the checks are worthless, and repair
 * the function. */
int minus(int a, int b)
{
    int d = a - b;
    if (a >= 0 && b < 0 && d < 0)
        return INT_MAX;
    if (a < 0 && b > 0 && d > 0)
        return INT_MIN;
    return d;
}
