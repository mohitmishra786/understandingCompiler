/* Exercise 3: this program is ready. What is missing is a good training input.
 * A day at this desk: of 1000 letters 850 are orders (o), 140 are returns (r) and
 * 10 are complaints (c). An order has 1 to 5 articles, a return has one.
 * Write such a day in small into train.txt. The file may have 40 lines. */
#include <stdio.h>
#include <stdlib.h>

static long order(const char *line)
{
    long sum = 0;
    for (char *at; *line >= ' '; line = at)
        if (sum += strtol(line, &at, 10), at == line)
            break;
    return sum;
}

int main(void)
{
    char line[80];
    long sold = 0, back = 0, angry = 0;
    while (fgets(line, sizeof line, stdin))
        if (line[0] == 'c')
            angry++;
        else if (line[0] == 'r')
            back += strtol(line + 1, NULL, 10);
        else if (line[0] == 'o')
            sold += order(line + 1);
    printf("%ld sold, %ld back, %ld angry\n", sold, back, angry);
}
