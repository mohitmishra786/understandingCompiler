/* Exercise 3: the position behind i in a ring of n places, where i is less
 * than n. After the last place comes place 0. n is not a constant, so the
 * compiler has to write a division here. Do it without one. */
unsigned next_place(unsigned i, unsigned n)
{
    return (i + 1) % n;
}
