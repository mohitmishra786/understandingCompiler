// Exercise 5: a list that grows. `push` has a short common case, and `grow`
// is a function of its own, so that the common case stays short in each
// place that calls it. But `grow` and `push` have a mistake each. One shows
// at the first number, and the other one when the list is full.
#include <cstdlib>

template <class T>
class List {
    T *items = nullptr;
    long count = 0, room = 0;

    __attribute__((noinline)) void grow()
    {
        room = 2 * room;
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
        if (count > room)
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
