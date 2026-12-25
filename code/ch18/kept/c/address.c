void keep(int *p);
void other(void);

// ANCHOR: sent
/* keep is in another file. It may store the address. */
int sent(int x)
{
    int y = x;
    keep(&y);
    int before = y;
    other();
    return before + y;
}
// ANCHOR_END: sent

// ANCHOR: lent
__attribute__((noinline)) static void add_one(int *p)
{
    *p += 1;
}

/* add_one uses the address and forgets it. */
int lent(int x)
{
    int y = x;
    add_one(&y);
    int before = y;
    other();
    return before + y;
}
// ANCHOR_END: lent
