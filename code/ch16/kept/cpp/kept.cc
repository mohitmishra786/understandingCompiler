// The same barriers as one template each, for every type that fits a register.
template <class T> static inline void use(T x)
{
    __asm__ volatile("" : : "r"(x));
}

template <class T> static inline T hide(T x)
{
    __asm__ volatile("" : "+r"(x));
    return x;
}

static constexpr int digits(unsigned n)
{
    int count = 1;
    for (; n > 9; n /= 10)
        count++;
    return count;
}

extern "C" void hidden_cpp(int rounds)
{
    for (int i = 0; i < rounds; i++)
        use(digits(hide(271828u)));
}

extern "C" int digits_cpp(unsigned n)
{
    return digits(n);
}
