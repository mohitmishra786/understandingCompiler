/* Exercise 1: how many days of the year lie before a month? The table is
 * filled by the first call, and each later call asks whether that has
 * happened. Let the compiler fill it. Then the table can be read-only, and
 * the question disappears. */

static int before[13];
static bool filled;

static void fill()
{
    const int days[] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
    for (int m = 0; m < 12; m++)
        before[m + 1] = before[m] + days[m];
    filled = true;
}

extern "C" int days_before(int month) /* 0 for January, 12 for the end */
{
    if (!filled)
        fill();
    return before[month];
}
