/* Exercise 3: turn a picture of SIDE x SIDE bytes on its diagonal. One of the
 * two pictures is always walked in the bad order. Visit small squares, so
 * that few lines are in use at any time. The test counts the lines that a
 * small memory has to load again. */
#include "turn.h"

void turn(void (*copy)(int row, int column))
{
    for (int r = 0; r < SIDE; r++)
        for (int c = 0; c < SIDE; c++)
            copy(r, c); /* to[c][r] = from[r][c] */
}
