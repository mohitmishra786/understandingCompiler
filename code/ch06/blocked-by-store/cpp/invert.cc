#include <vector>

// ANCHOR: invert
extern "C" void invert(std::vector<unsigned char> &v)
{
    for (std::size_t i = 0; i < v.size(); i++)
        v[i] = ~v[i];
}
// ANCHOR_END: invert

// The next two let the test, which is written in C, make a vector and read it.
extern "C" void *new_vector(const unsigned char *p, long n)
{
    return new std::vector<unsigned char>(p, p + n);
}

extern "C" void read_and_free(void *vector, unsigned char *p)
{
    auto *v = static_cast<std::vector<unsigned char> *>(vector);
    for (unsigned char x : *v)
        *p++ = x;
    delete v;
}
