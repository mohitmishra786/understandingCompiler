// ANCHOR: lowest
unsigned char lowest_byte(const int *p)
{
    const unsigned char *bytes = (const unsigned char *)p;
    return bytes[0];
}
// ANCHOR_END: lowest

// ANCHOR: store
void store_number(int *p)
{
    *p = 0x12345678;
}
// ANCHOR_END: store
