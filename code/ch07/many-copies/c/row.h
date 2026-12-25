#include <stdint.h>
typedef void work(uint32_t *v);
enum { SITES = 256 };
extern work *const sites[SITES];
