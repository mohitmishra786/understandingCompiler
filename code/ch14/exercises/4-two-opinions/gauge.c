/* Exercise 4: the gauge shows nonsense, and no compiler complains. Repair it, so that
 * two files can never again have two opinions: write the declarations once, in tank.h,
 * and include it in both files. */
extern float level;

int percent_full(void)
{
    return (int)(level / 200 * 100);
}
