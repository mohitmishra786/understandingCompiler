#include <atomic>

// ANCHOR: score
static void note(std::atomic<int> &best, int score)
{
    constexpr auto relaxed = std::memory_order_relaxed;
    int seen = best.load(relaxed);
    while (seen < score &&
           !best.compare_exchange_weak(seen, score, relaxed))
        ; // `seen` holds the new value now
}
// ANCHOR_END: score

extern "C" void note_cpp(std::atomic<int> *best, int score) { note(*best, score); }
