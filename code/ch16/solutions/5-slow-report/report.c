/* strcat does not know where the text ends. It looks for the end from the first character
 * on, for each new line, so the work grows with the square of the number of lines. The end
 * is known here: it is where the last line stopped. In a profile the time is in strcat or
 * strlen, a function of the library, so look at who has called it. */
#include <stdio.h>
enum { SALES = 20000 };
static int cents[SALES];
static char text[SALES * 16];

void read_sales(int n)
{
    unsigned x = 7;
    for (int i = 0; i < n; i++) {
        x = x * 1664525 + 1013904223;
        cents[i] = (int)(x >> 16) % 5000 + 1;
    }
}

void add_line(int amount)
{
    static int end;
    end += sprintf(text + end, "%d.%02d\n", amount / 100, amount % 100);
}

long sum(int n)
{
    long all = 0;
    for (int i = 0; i < n; i++)
        all += cents[i];
    return all;
}

int main(void)
{
    read_sales(SALES);
    for (int i = 0; i < SALES; i++)
        add_line(cents[i]);
    fputs(text, stdout);
    printf("sum %ld\n", sum(SALES));
}
