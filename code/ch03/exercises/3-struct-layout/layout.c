/* Exercise 3: the two listings next to this file work on an array of
 * `struct plot`. Find the order and the types of the fields. The names are
 * given: long owner, int width, int height, short tag. This order is wrong. */
struct plot {
    int width;
    int height;
    long owner;
    short tag;
};

long area(const struct plot *plots, long i)
{
    return (long)plots[i].width * plots[i].height;
}

void grow(struct plot *plots, long i, long owner)
{
    plots[i].owner = owner;
    plots[i].tag++;
    plots[i].width++;
}
