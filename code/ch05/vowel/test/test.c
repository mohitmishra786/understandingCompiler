#include "check.h"
#include <stdbool.h>
bool is_vowel(char), ref_is_vowel(char), is_vowel_by_hand(char), is_vowel_rs(uint8_t);

int main(void)
{
    for (int i = 0; i < 256; i++) {
        char c = (char)i;
        bool want = i != 0 && strchr("aeiou", c) != NULL;
        CHECK_SAME(is_vowel(c), want, i);
        CHECK_SAME(ref_is_vowel(c), want, i);
        CHECK_SAME(is_vowel_by_hand(c), want, i);
        CHECK_SAME(is_vowel_rs((uint8_t)c), want, i);
    }
    puts("ok");
}
