/* Exercise 1: an order takes 48 bytes. Bring it to 32 without removing a
 * field or changing a type. */
#include <stddef.h>
#include <stdint.h>

struct order {
    uint8_t status;
    uint64_t id;
    uint16_t items;
    double total;
    uint8_t country;
    uint32_t customer;
    uint16_t discount;
};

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
