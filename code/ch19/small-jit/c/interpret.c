#include "recipe.h"

// ANCHOR: interpret
/* Do what the list says, step by step. */
unsigned long interpret(const struct step *s, int steps,
                        unsigned long x)
{
    for (int i = 0; i < steps; i++) {
        unsigned long number = (unsigned long)s[i].number;
        switch (s[i].op) {
        case '+': x += number; break;
        case '-': x -= number; break;
        case '*': x *= number; break;
        }
    }
    return x;
}
// ANCHOR_END: interpret
