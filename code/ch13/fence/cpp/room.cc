#include <atomic>

// ANCHOR: fence
static bool enter(std::atomic<int> &mine, const std::atomic<int> &other)
{
    mine.store(1, std::memory_order_relaxed);
    std::atomic_thread_fence(std::memory_order_seq_cst);
    return other.load(std::memory_order_relaxed) == 0;
}
// ANCHOR_END: fence

extern "C" bool enter_cpp(std::atomic<int> *mine, const std::atomic<int> *other)
{
    return enter(*mine, *other);
}
