/* Exercise 1: this counter should guess like the one in section 10.3, and it
 * does so for short rows. After a long row of "yes" it needs forever to learn
 * that the answer has changed. Find the reason and repair it. */
#include <stdbool.h>

int wrong_guesses(const bool *jumped, int n)
{
    int wrong = 0, counter = 2; /* 2 and more means "yes" */
    for (int i = 0; i < n; i++) {
        wrong += (counter >= 2) != jumped[i];
        counter += jumped[i] ? 1 : -1;
    }
    return wrong;
}
