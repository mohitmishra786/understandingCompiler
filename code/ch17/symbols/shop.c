/* One name of each kind. */
#include <stdio.h>

int open_hours = 8;               /* a value at the start: .data */
int visitors[1000];               /* all zero: .bss */
const char greeting[] = "hello";  /* nobody writes it: .rodata */
static int secret = 42;           /* only for this file */

static __attribute__((noinline)) int discount(int cents)
{
    secret += 1;
    return cents / secret;
}

/* another file may bring a better one */
__attribute__((weak)) int tip(void)
{
    return 0;
}

int pay(int cents)
{
    visitors[open_hours]++;
    puts(greeting);
    return cents - discount(cents) + tip();
}
