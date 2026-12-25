#include <stdbool.h>

// ANCHOR: vowel
bool is_vowel(char c)
{
    return c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u';
}
// ANCHOR_END: vowel

// ANCHOR: byhand
bool is_vowel_by_hand(char c)
{
    unsigned place = (unsigned char)c - 'a'; /* a is 0, z is 25 */
    unsigned vowels = 1u << 0 | 1u << 4 | 1u << 8 | 1u << 14 | 1u << 20;
    return place < 32 && (vowels >> place & 1);
}
// ANCHOR_END: byhand
