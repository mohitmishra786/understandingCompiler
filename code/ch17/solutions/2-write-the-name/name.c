/* The length says where the name ends. Without it, nobody could tell the function `area` with
 * two integers from a function `areai` with one. And something has to stand for "nothing". */
#include <stdio.h>
#include <string.h>

void linker_name(char *out, const char *name, const char *types)
{
    sprintf(out, "_Z%zu%s%s", strlen(name), name, *types ? types : "v");
}
