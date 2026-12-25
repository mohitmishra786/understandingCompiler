/* Split a text with many fields. Argument: a file, and how often to read it. */
#include <stdio.h>
#include <stdlib.h>
#include "c/field.h"
static char text[1 << 20];

int main(int argc, char **argv)
{
    FILE *f = fopen(argv[1], "r");
    size_t n = f ? fread(text, 1, sizeof text - 1, f) : 0;
    long fields = 0;
    for (int r = argc > 2 ? atoi(argv[2]) : 1; r > 0; r--)
        for (size_t at = 0; at < n; at += (size_t)field_length(text + at) + 1)
            fields++;
    printf("%ld fields\n", fields);
}
