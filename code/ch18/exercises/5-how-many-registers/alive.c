/* Exercise 5: how many registers does a program without jumps need? Step i makes value i from
 * the values left and right (-1 if there is none). The value `result` is needed at the end.
 *
 * A value needs a register from the step that makes it until its last use. In the step of its
 * last use, the register is free again for the new value. Return the largest number of values
 * that are needed at the same time, counted after each step. Values that nobody needs do not
 * count. */
struct step { int left, right; };

int registers(const struct step *s, int n, int result)
{
    (void)s, (void)result;
    return n;
}
