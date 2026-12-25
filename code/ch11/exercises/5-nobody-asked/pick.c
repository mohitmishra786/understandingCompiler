/* Exercise 5: a program has two versions of the same function, and one of them
 * needs AVX2. `pick` returns the version that is right for this processor. Now
 * it returns the fast one always, and on an old processor the program would
 * stop with "illegal instruction". Ask first. The test replaces the answer of
 * the processor, so call `has_avx2` and not the compiler's function. */
#include <stdbool.h>

typedef long version(const int *x, long n);
extern version sum_plain, sum_avx2;
bool has_avx2(void); /* asks the processor, which takes about 100 cycles */

version *pick(void)
{
    return sum_avx2;
}
