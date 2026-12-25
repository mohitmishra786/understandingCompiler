/* The program is unchanged. train.txt has the same shares as the day: 34 orders with
 * 1 to 5 articles, 6 returns, and no complaint, because 0.4 of a letter is none. */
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
