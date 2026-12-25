#include "station.h"

// ANCHOR: warmest
int warmest(const int *raw, int n)
{
    int best = -64;
    for (int i = 0; i < n; i++) {
        int t = celsius(raw[i]);
        if (t > best)
            best = t;
    }
    return best;
}
// ANCHOR_END: warmest
