/* Reverse an array of five numbers with both swaps. */
#include <stdio.h>
void swap_plain(int *a, int *b), swap_xor(int *a, int *b);

static void reverse(const char *name, void (*swap)(int *, int *))
{
    int a[] = {10, 20, 30, 40, 50};
    for (int low = 0, high = 4; low <= high; low++, high--)
        swap(&a[low], &a[high]);
    printf("%-6s", name);
    for (int i = 0; i < 5; i++)
        printf(" %d", a[i]);
    putchar('\n');
}

int main(void)
{
    reverse("plain", swap_plain);
    reverse("xor", swap_xor);
}
