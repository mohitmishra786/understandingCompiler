// ANCHOR: restrict
void divide(float *restrict row, const float *restrict by, int n)
{
    for (int i = 0; i < n; i++)
        row[i] /= *by;
}
// ANCHOR_END: restrict

// ANCHOR: plain
void divide_plain(float *row, const float *by, int n)
{
    for (int i = 0; i < n; i++)
        row[i] /= *by;
}
// ANCHOR_END: plain

// ANCHOR: value
void divide_value(float *row, float by, int n)
{
    for (int i = 0; i < n; i++)
        row[i] /= by;
}
// ANCHOR_END: value
