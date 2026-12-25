#include <stdatomic.h>
struct card {
    int number;
    struct card *below;
};
void lay(struct card *_Atomic *top, struct card *new);
