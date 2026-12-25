/* Exercise 2: somebody has added a color and forgotten its name. Add the
 * name, and then a check that stops the build the next time. The test adds
 * another color without a name and expects an error from the compiler. */

enum color { RED, GREEN, BLUE, YELLOW, COLORS };

static const char *const names[] = {"red", "green", "blue"};

const char *name_of(enum color c)
{
    return (int)c < (int)(sizeof names / sizeof names[0]) ? names[c] : "?";
}
