/* Three lines: one that only the first thread writes, one that only the
 * second one writes, and one that nobody writes. `room` could share a line
 * with nobody else: if it stood next to `head`, each addition would take the
 * line away from the thread that removes.
 *
 * _Alignas on a field also gives the whole struct this alignment. Bytes
 * between the fields alone would not be enough, because the struct could then
 * start in the middle of a line. */
#include <stddef.h>
#include "queue.h"

struct queue {
    _Alignas(64) long head;
    _Alignas(64) long tail;
    _Alignas(64) long room;
};

struct places places(void)
{
    return (struct places){offsetof(struct queue, head), offsetof(struct queue, tail),
                           offsetof(struct queue, room), _Alignof(struct queue)};
}
