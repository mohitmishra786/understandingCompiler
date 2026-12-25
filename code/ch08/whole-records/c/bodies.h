// ANCHOR: together
struct body {
    float x, y, z, mass;
    float vx, vy, vz, spin;
}; /* 32 bytes */
// ANCHOR_END: together

// ANCHOR: apart
struct bodies {
    float *x, *y, *z, *mass;
    float *vx, *vy, *vz, *spin;
};
// ANCHOR_END: apart
float energy(const struct body *b, const int *order, long n);
float energy_apart(const struct bodies *b, const int *order, long n);
