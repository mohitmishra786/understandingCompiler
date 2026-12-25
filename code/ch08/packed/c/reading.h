#include <stdint.h>

// ANCHOR: reading
struct __attribute__((packed)) reading {
    uint8_t kind;
    uint32_t value;
    uint16_t battery;
}; /* 7 bytes, as they arrive from the sensor */
// ANCHOR_END: reading
uint32_t value_of(const struct reading *r);
