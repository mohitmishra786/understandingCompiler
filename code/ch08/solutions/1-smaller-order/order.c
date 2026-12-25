/* The largest fields come first, so no field needs a gap in front of it. The
 * 6 bytes at the end stay: the size has to be a multiple of 8, or the `id` of
 * the next order in an array would be misaligned.
 *
 * `packed` is a common wrong answer. It gives 26 bytes, but nobody can take
 * the address of a field safely any more. */
#include <stddef.h>
#include <stdint.h>

struct order {
    uint64_t id;
    double total;
    uint32_t customer;
    uint16_t items;
    uint16_t discount;
    uint8_t status;
    uint8_t country;
}; /* 8 + 8 + 4 + 2 + 2 + 1 + 1 = 26, and 6 bytes behind them */

size_t order_size(void)
{
    return sizeof(struct order);
}

/* Fill an order and read it again. The test checks that nothing is lost. */
double order_check(uint8_t status, uint64_t id, uint16_t items, double total,
                   uint8_t country, uint32_t customer, uint16_t discount)
{
    struct order o = {.status = status, .id = id, .items = items, .total = total,
                      .country = country, .customer = customer, .discount = discount};
    return o.status + o.id + o.items + o.total + o.country + o.customer + o.discount;
}
