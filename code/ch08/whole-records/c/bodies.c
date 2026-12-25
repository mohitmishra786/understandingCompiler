#include "bodies.h"

// ANCHOR: energy
float energy(const struct body *b, const int *order, long n)
{
    float total = 0;
    for (long i = 0; i < n; i++) {
        const struct body *p = &b[order[i]];
        float v2 = p->vx * p->vx + p->vy * p->vy + p->vz * p->vz;
        total += p->mass * v2;
    }
    return total / 2;
}
// ANCHOR_END: energy

float energy_apart(const struct bodies *b, const int *order, long n)
{
    float total = 0;
    for (long i = 0; i < n; i++) {
        int k = order[i];
        total += b->mass[k] * (b->vx[k] * b->vx[k] + b->vy[k] * b->vy[k] + b->vz[k] * b->vz[k]);
    }
    return total / 2;
}
