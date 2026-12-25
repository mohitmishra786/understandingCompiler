#include "tariff.h"

// ANCHOR: total
int total(const tariff &t, const int *weight, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += t.price(weight[i]);
    return sum;
}
// ANCHOR_END: total

// ANCHOR: final
int total_letters(const letter &t, const int *weight, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += t.price(weight[i]);
    return sum;
}
// ANCHOR_END: final
