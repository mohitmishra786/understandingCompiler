// ANCHOR: louder
/* Copy a row of numbers, and make each one louder. */
void louder(float *to, const float *x, int n)
{
    for (int i = 0; i < n; i++)
        to[i] = x[i] * 1.5f;
}
// ANCHOR_END: louder
