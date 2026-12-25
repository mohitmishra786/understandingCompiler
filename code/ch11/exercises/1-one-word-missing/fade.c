/* Exercise 1: make every sample of a sound quieter. The strength is behind a
 * pointer, and the compiler loads it again in each round. So GCC at -O2
 * handles one sample at a time. Find out why it has to, and change the
 * function so that it uses vector instructions. (Clang and GCC at -O3 already
 * do, with a check in front of the loop. That should not be needed either.) */
void fade(float *sound, const float *strength, int n)
{
    for (int i = 0; i < n; i++)
        sound[i] *= *strength;
}
