// ANCHOR: times
int times_10(int x) { return x * 10; }
int times_7(int x) { return x * 7; }
int times_45(int x) { return x * 45; }
int times_100(int x) { return x * 100; }
int times_1000(int x) { return x * 1000; }
// ANCHOR_END: times

// ANCHOR: byhand
/* The same as times_7, written by hand. */
int times_7_by_hand(int x)
{
    return (int)(((unsigned)x << 3) - (unsigned)x);
}
// ANCHOR_END: byhand
