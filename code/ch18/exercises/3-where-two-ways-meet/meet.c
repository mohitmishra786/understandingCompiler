/* Exercise 3: where does a variable need a phi? A block needs one if two ways lead into it
 * and bring different values. A phi is a new value too, so it can make another phi necessary.
 *
 * Block 0 is the start, and nothing leads into it. The code below writes a phi wherever two
 * ways meet. That is correct, and it is far too many. */
#include "meet.h"

void meet(const struct block *b, int blocks, bool *phi)
{
    for (int i = 0; i < blocks; i++)
        phi[i] = b[i].ways == 2;
}
