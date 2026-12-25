#include <stdint.h>
#include <string.h>

// ANCHOR: sum
uint64_t sum_words(const char *p, long n, long step)
{
    uint64_t total = 0, word;
    for (long i = 0; i < n; i++) {
        memcpy(&word, p + i * step, sizeof word);
        total += word;
    }
    return total;
}
// ANCHOR_END: sum
