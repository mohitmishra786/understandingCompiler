/* `strength` could point into `sound`. Then the first round would change the
 * number that all later rounds need. Read it once before the loop. Now a
 * change of `sound` cannot reach it, and the loop writes to one array only, so
 * no check for overlap is needed.
 *
 * `restrict` at `sound` works as well, but it is a promise that every caller
 * has to keep. The copy makes the function right for all of them.
 *
 * A common wrong answer is `const`. It only says that this function will not
 * write through `strength`. It says nothing about `sound`. */
void fade(float *sound, const float *strength, int n)
{
    const float by = *strength;
    for (int i = 0; i < n; i++)
        sound[i] *= by;
}
