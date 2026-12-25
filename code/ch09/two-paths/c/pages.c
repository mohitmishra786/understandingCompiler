// ANCHOR: pages
int pages(int wide)
{
    int per_page = wide ? 32 : 48;
    return 960 / per_page;
}
// ANCHOR_END: pages

// ANCHOR: same
int margin(int wide)
{
    int left = wide ? 6 : 10;
    int right = wide ? 14 : 10;
    return left + right;
}
// ANCHOR_END: same
