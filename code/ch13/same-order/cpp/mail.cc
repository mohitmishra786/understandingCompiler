#include <atomic>

// ANCHOR: mail
static void put(std::atomic<int> &price, std::atomic<int> &ready, int p)
{
    price.store(p, std::memory_order_relaxed);
    ready.store(1, std::memory_order_release);
}

static int look(const std::atomic<int> &price, const std::atomic<int> &ready)
{
    if (!ready.load(std::memory_order_acquire))
        return -1;
    return price.load(std::memory_order_relaxed);
}
// ANCHOR_END: mail

extern "C" void put_cpp(std::atomic<int> *price, std::atomic<int> *ready, int p)
{
    put(*price, *ready, p);
}

extern "C" int look_cpp(std::atomic<int> *price, std::atomic<int> *ready)
{
    return look(*price, *ready);
}
