/* Translate the recipe from the command line, and write its machine code into a file.
 * Usage: show FILE X STEP...    for example: show code.bin 100 +5 '*3' -1 */
#include "c/recipe.h"
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv)
{
    struct step s[100];
    int steps = 0;
    for (int i = 3; i < argc && steps < 100; i++)
        s[steps++] = (struct step){argv[i][0], atoi(argv[i] + 1)};
    unsigned char *code = room();
    int bytes = translate(s, steps, code);
    FILE *f = fopen(argv[1], "wb");
    fwrite(code, 1, (size_t)bytes, f);
    fclose(f);
    unsigned long x = strtoul(argv[2], NULL, 10);
    printf("interpreted: %lu\n", interpret(s, steps, x));
    printf("translated:  %lu\n", allow(code, bytes)(x));
}
