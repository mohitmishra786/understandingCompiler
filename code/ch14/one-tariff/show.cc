#include <cstdio>
#include "cpp/tariff.h"
int total(const tariff &t, const int *weight, int n);

int main()
{
    static const int weight[] = {20, 80, 51, 50};
    letter l;
    std::printf("%d\n", total(l, weight, 4));
}
