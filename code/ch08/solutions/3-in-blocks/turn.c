/* Inside of a square of 64 x 64 bytes, both pictures use 64 lines, one for
 * each row. They stay in the small memory until the square is done, so each
 * line is loaded once for a square and all of its 64 bytes are used.
 *
 * A square that is much smaller also works, but loads each line several
 * times. A much larger one needs more lines than the memory holds, and then
 * we are back at the start. This technique is called blocking or tiling. */
#include "turn.h"

enum { BLOCK = 64 };

void turn(void (*copy)(int row, int column))
{
    for (int top = 0; top < SIDE; top += BLOCK)
        for (int left = 0; left < SIDE; left += BLOCK)
            for (int r = top; r < top + BLOCK; r++)
                for (int c = left; c < left + BLOCK; c++)
                    copy(r, c);
}
