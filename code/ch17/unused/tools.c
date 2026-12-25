/* A box of tools. The program needs one, and that one needs another. */
int cut(int x) { return x / 2; }
int measure(int x) { return cut(x) + 1; }
int paint(int x) { return x * 3; }
int polish(int x) { return paint(x) - 1; }
static const int samples[1000] = {1, 2, 3};
int sample(int i) { return samples[i % 1000]; }
