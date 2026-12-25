// ANCHOR: smaller
int smaller(int a, int b)
{
    return a < b ? a : b;
}

int smaller_with_bits(int a, int b)
{
    return b ^ ((a ^ b) & -(a < b));
}
// ANCHOR_END: smaller
