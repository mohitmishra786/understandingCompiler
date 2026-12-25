/* The body stands in the header, so each file that includes it can expand the
 * call. `static inline` gives each file a function of its own, and the linker
 * finds no name twice. */
static inline int gray(int red, int green, int blue)
{
    return (red * 77 + green * 150 + blue * 29) >> 8;
}
