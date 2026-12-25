// ANCHOR: swim
/* The distance of all lanes: laps times length, and the last piece. */
float swim(const float *laps, const float *rest, int lanes)
{
    float most = 0;
    for (int i = 0; i < lanes; i++) {
        float d = laps[i] * 50.0f + rest[i];
        most = d > most ? d : most;
    }
    return most;
}
// ANCHOR_END: swim

// ANCHOR: mask
/* Clear the flags `off`, and count what is left. */
int left_on(unsigned long flags, unsigned long off)
{
    return __builtin_popcountl(flags & ~off);
}
// ANCHOR_END: mask
