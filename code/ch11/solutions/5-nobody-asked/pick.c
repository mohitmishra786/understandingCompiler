/* Ask once and keep the answer. The question is slow compared with a short
 * sum, and the processor does not change while the program runs.
 *
 * A common wrong answer calls has_avx2 each time. That is correct, but the
 * test counts the calls. A second one uses `if (!chosen)` and stores the
 * result in a local variable that is gone after the call. */
#include <stdbool.h>
#include <stddef.h>

typedef long version(const int *x, long n);
extern version sum_plain, sum_avx2;
bool has_avx2(void);

version *pick(void)
{
    static version *chosen = NULL;
    if (!chosen)
        chosen = has_avx2() ? sum_avx2 : sum_plain;
    return chosen;
}
