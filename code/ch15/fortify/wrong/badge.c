#include <stdio.h>
#include <string.h>

// ANCHOR: badge
/* Print a badge for a visitor. The name comes from outside. */
void badge(const char *name)
{
    char line[16];
    strcpy(line, name);
    line[0] = line[0] >= 'a' && line[0] <= 'z' ? line[0] - 32 : line[0];
    puts(line);
}
// ANCHOR_END: badge
