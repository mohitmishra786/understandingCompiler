/* Print the slot of three hashes. */
#include <limits.h>
#include <stdio.h>
int slot(int), slot_safe(int);

int main(void)
{
    int hash[] = {27, -27, INT_MIN};
    for (int i = 0; i < 3; i++)
        printf("%12d  slot %2d  safe %d\n", hash[i], slot(hash[i]),
               slot_safe(hash[i]));
}
