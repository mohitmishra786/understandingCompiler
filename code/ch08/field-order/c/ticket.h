#include <stdbool.h>

// ANCHOR: ticket
struct ticket {
    bool paid;
    double price;
    bool used;
    int seat;
};
// ANCHOR_END: ticket

// ANCHOR: sorted
struct sorted {
    double price;
    int seat;
    bool paid;
    bool used;
};
// ANCHOR_END: sorted
