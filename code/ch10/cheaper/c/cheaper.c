// ANCHOR: cheaper
int cheaper(int a, int b)
{
    return a < b ? a : b;
}

int cheaper_if(int a, int b)
{
    if (a < b)
        return a;
    return b;
}
// ANCHOR_END: cheaper
