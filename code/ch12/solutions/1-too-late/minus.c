#include <limits.h>
/* If a >= 0 and b < 0, then a - b is greater than 0 in arithmetic without
 * limits. The only way to a negative d is an overflow, and the compiler may
 * assume that there is none. So both conditions are always false for it.
 *
 * The question has to be asked before the subtraction, or in a type with
 * enough room. In 64 bits the difference of two ints always fits.
 *
 * A common wrong answer is -fwrapv. It makes this function work, but only in
 * builds that have the option. The next person who copies the file does not
 * know that. */
int minus(int a, int b)
{
    long long d = (long long)a - b;
    return d > INT_MAX ? INT_MAX : d < INT_MIN ? INT_MIN : (int)d;
}
