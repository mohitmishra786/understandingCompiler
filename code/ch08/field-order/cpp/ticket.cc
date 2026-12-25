// ANCHOR: checked
#include <cstddef>

struct Ticket {
    double price;
    int seat;
    bool paid;
    bool used;
};
static_assert(sizeof(Ticket) == 16, "somebody has changed the ticket");
static_assert(offsetof(Ticket, seat) == 8);
// ANCHOR_END: checked

extern "C" int size_cpp() { return sizeof(Ticket); }
