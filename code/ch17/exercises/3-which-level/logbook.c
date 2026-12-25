/* Exercise 3: this file and storage.c become two libraries. Each has its own idea of a
 * `level`, and nobody outside needs either of them. Change both files so that the program
 * is right for each order of the libraries. */
#include <stdio.h>

int level(void) /* 1: write only what is important */
{
    return 1;
}

void log_line(const char *text)
{
    if (level() == 1)
        puts(text);
}
