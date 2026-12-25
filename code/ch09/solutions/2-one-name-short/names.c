/* The size of the array is known to the compiler, and so is the number of
 * colors. _Static_assert compares them during the build and leaves nothing
 * in the program. Without `[COLORS]` between the brackets the array has as
 * many elements as there are names, and that is what we want to count. */

enum color { RED, GREEN, BLUE, YELLOW, COLORS };

static const char *const names[] = {"red", "green", "blue", "yellow"};
_Static_assert(sizeof names / sizeof names[0] == COLORS, "each color needs a name");

const char *name_of(enum color c)
{
    return names[c];
}
