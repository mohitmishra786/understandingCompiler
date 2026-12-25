#include <atomic>

// ANCHOR: ticket
static std::atomic<int> last_ticket_cpp;

extern "C" int next_ticket_cpp()
{
    return last_ticket_cpp.fetch_add(1, std::memory_order_relaxed) + 1;
}
// ANCHOR_END: ticket
