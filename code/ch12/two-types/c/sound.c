// ANCHOR: half
struct sound {
    float *sample;
    int count;
};

void half_all(struct sound *s)
{
    for (int i = 0; i < s->count; i++)
        s->sample[i] *= 0.5f;
}
// ANCHOR_END: half
