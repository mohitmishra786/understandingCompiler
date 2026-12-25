/* The factor in front of the index is the size of the struct: 24 bytes. The
 * offsets in the brackets give the places of the fields, and the size of each
 * access gives the type. The word of 2 bytes is the tag, the 8 bytes are the
 * owner. In `grow` one of the two ints is changed. The source says that this
 * is the width, so the other one is the height.
 *
 * After the tag at offset 0 the next field has to start at a multiple of 4,
 * so 2 bytes stay unused there, and 4 more behind the height.
 *
 * Common wrong answer: the fields in the order of the offsets, but without
 * the unused bytes. The compiler adds them by itself. */
struct plot {
    short tag;
    int width;
    long owner;
    int height;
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
