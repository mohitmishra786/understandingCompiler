// ANCHOR: total
struct order {
    int part[4];
    int paid;
};

int total(const struct order *o, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += o->part[i];
    return sum;
}
// ANCHOR_END: total

// ANCHOR: used
/* How many parts are in use? -1 if n is too large. */
int used(const struct order *o, int n)
{
    int count = 0;
    for (int i = 0; i < n; i++)
        count += o->part[i] > 0;
    return n > 4 ? -1 : count;
}
// ANCHOR_END: used

// ANCHOR: checked
int used_checked(const struct order *o, int n)
{
    if (n > 4)
        return -1;
    int count = 0;
    for (int i = 0; i < n; i++)
        count += o->part[i] > 0;
    return count;
}
// ANCHOR_END: checked
