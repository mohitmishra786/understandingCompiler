/* The counter has to stop at 0 and at 3. Then two surprises are enough to
 * change the guess, no matter how long the row before was. Without the limits
 * a thousand times "yes" have to be undone by a thousand times "no". */
#include <stdbool.h>

int wrong_guesses(const bool *jumped, int n)
{
    int wrong = 0, counter = 2;
    for (int i = 0; i < n; i++) {
        wrong += (counter >= 2) != jumped[i];
        if (jumped[i] && counter < 3)
            counter++;
        else if (!jumped[i] && counter > 0)
            counter--;
    }
    return wrong;
}
