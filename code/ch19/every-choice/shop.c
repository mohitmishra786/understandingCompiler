/* A program with four functions. Each one can be expanded at its calls or be called. sizes.sh
 * defines A, B, C and D as one of the two attributes. */
#define EXPAND static inline __attribute__((always_inline))
#define CALL static __attribute__((noinline))

A int tax(int cents) { return cents * 19 / 100; }

B int digits(unsigned x)
{
    int n = 1;
    for (; x > 9; x /= 10)
        n++;
    return n;
}

C int pad(int width, int x) { return width > digits((unsigned)x) ? width - digits((unsigned)x) : 0; }

D int total(const int *cents, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += cents[i] + tax(cents[i]);
    return sum;
}

int bill(const int *cents, int n) { return total(cents, n) + tax(n); }
int line(int x) { return pad(8, x) + pad(6, x + 1); }
int last(const int *cents, int n) { return cents[n - 1] + tax(cents[n - 1]) + digits((unsigned)n); }
