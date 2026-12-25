/* Exercise 4: a well-known hash is h = h * 31 + s[i] for each byte. Each round
 * waits for the product of the round before. Take four bytes in each round,
 * with one product in the chain. This attempt mixes them in a wrong way: write
 * down what four rounds of the plain loop do to h and to each byte. */
#include <stdint.h>

uint32_t hash(const uint8_t *s, long n)
{
    uint32_t h = 0;
    long i = 0;
    for (; i + 4 <= n; i += 4)
        h = h * 31 + s[i] + s[i + 1] + s[i + 2] + s[i + 3];
    for (; i < n; i++)
        h = h * 31 + s[i];
    return h;
}
