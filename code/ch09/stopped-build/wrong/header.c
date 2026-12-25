#include <assert.h>
#include <stdint.h>

struct header {
    uint16_t kind;
    uint32_t length;
};
_Static_assert(sizeof(struct header) == 6, "the format has 6 bytes");
