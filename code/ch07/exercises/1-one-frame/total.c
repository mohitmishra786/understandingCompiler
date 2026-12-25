/* Exercise 1: the sum of n floats, with a recursion and without a loop. This
 * function has a frame for each element, because the order of the additions
 * may not change. The numbers of the test are whole and small, so for them
 * every order gives the same sum. Write a recursion that needs one frame. */

float total(const float *x, int n)
{
    if (n == 0)
        return 0;
    return x[0] + total(x + 1, n - 1);
}
