// ANCHOR: gate
void gate(int *sound, long n, int quiet)
{
    for (long i = 0; i < n; i++)
        if (sound[i] < quiet)
            sound[i] = sound[i] / 4;
}
// ANCHOR_END: gate

// ANCHOR: always
void gate_always(int *sound, long n, int quiet) /* stores all */
{
    for (long i = 0; i < n; i++)
        sound[i] = sound[i] < quiet ? sound[i] / 4 : sound[i];
}
// ANCHOR_END: always
