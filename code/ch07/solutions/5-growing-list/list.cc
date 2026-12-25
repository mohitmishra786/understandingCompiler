// Twice nothing is nothing, so `grow` needs a first size. And the list is full
// when `count` equals `room`. With `>` one number is written behind the end of
// the memory, which often goes unnoticed for a long time. The tool of
// section 3.12, AddressSanitizer, finds it at once.
#include <cstdlib>

template <class T>
class List {
    T *items = nullptr;
    long count = 0, room = 0;

    __attribute__((noinline)) void grow()
    {
        room = room ? 2 * room : 8;
        items = static_cast<T *>(std::realloc(items, room * sizeof(T)));
        if (!items)
            std::abort();
    }

public:
    ~List() { std::free(items); }
    long size() const { return count; }
    const T &operator[](long i) const { return items[i]; }

    void push(const T &item)
    {
        if (count == room)
            grow();
        items[count++] = item;
    }
};

extern "C" long sum_of_squares(long n)
{
    List<long> list;
    for (long i = 0; i < n; i++)
        list.push(i * i);
    long total = 0;
    for (long i = 0; i < list.size(); i++)
        total += list[i];
    return total;
}
