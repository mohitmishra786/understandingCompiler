// ANCHOR: swap
void swap_plain(int *a, int *b)
{
    int old = *a;
    *a = *b;
    *b = old;
}

void swap_xor(int *a, int *b)
{
    *a ^= *b;
    *b ^= *a;
    *a ^= *b;
}
// ANCHOR_END: swap

// ANCHOR: local
/* a - b after the two were swapped, so b - a. */
int swapped_difference(int a, int b)
{
    a ^= b;
    b ^= a;
    a ^= b;
    return a - b;
}
// ANCHOR_END: local
