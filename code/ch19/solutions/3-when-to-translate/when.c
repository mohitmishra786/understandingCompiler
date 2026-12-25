/* Translate when the slow calls have wasted as much as the translation costs. If no more calls
 * come, we paid for the translation in vain, and it cost as much as the waste before it: twice
 * the best. If many come, we waited a little too long, and again it was at most twice.
 *
 * The common mistake is to use a fixed number of calls. It is wrong as soon as the functions
 * have different sizes. */
#include <stdbool.h>

bool translate_now(long calls, long slow, long fast, long make)
{
    return calls * (slow - fast) >= make;
}
