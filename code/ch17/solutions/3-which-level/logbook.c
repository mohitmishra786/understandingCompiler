/* `static` keeps a name inside of its file, and then the linker never compares the two. A
 * different name would also do, until a third library has the same idea. The other way, to
 * find an order of the libraries that works, only hides the problem. */
#include <stdio.h>

static int level(void) /* 1: write only what is important */
{
    return 1;
}

void log_line(const char *text)
{
    if (level() == 1)
        puts(text);
}
