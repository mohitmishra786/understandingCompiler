/* `steps` is counted and never used. */
int half_life(unsigned atoms)
{
    int steps = 0, years = 0;
    while (atoms > 1) {
        atoms /= 2;
        steps = steps + 1;
        years = years + 12;
    }
    return years;
}
