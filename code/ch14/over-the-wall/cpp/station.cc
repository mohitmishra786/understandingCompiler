#include <algorithm>
#include <cstdio>
#include "sensor.h"

int warmest(const int *raw, int n)
{
    int best = -64;
    for (int i = 0; i < n; i++)
        best = std::max(best, celsius(raw[i]));
    return best;
}

int main()
{
    static const int raw[] = {512, 700, 688, 530};
    std::printf("%d\n", warmest(raw, 4));
}
