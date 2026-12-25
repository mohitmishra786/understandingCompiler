/* The program of exercise 3. Do not change it. */
#include <stdio.h>
void log_line(const char *text);
void store(int boxes);

int main(void)
{
    store(80);
    log_line("80 boxes");
    store(95);
    log_line("95 boxes");
}
