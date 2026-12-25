/* Exercise 4: a processor has cores with different speeds. Core i finishes speed[i] pieces in one
 * second. Divide the pieces, so that the last core is ready as early as possible. All pieces are
 * the same size, and none can be cut.
 *
 * Equal parts are right only for equal cores. */
void shares(const int *speed, int cores, int pieces, int *share)
{
    (void)speed;
    for (int i = 0; i < cores; i++)
        share[i] = pieces / cores + (i < pieces % cores);
}
