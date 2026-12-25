// ANCHOR: slot
int slot(int hash)
{
    int h = hash < 0 ? -hash : hash;
    if (h < 0) /* can that happen? */
        h = 0;
    return h % 10;
}
// ANCHOR_END: slot

// ANCHOR: safe
int slot_safe(int hash)
{
    unsigned h = hash < 0 ? 0u - (unsigned)hash : (unsigned)hash;
    return (int)(h % 10);
}
// ANCHOR_END: safe
