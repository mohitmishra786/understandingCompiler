#include <stdbool.h>
struct link { int from, to; }; /* a relocation in section `from` names a symbol in `to` */
void mark(const struct link *link, int links, int s, bool *needed);
