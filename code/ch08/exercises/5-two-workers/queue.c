/* Exercise 5: one thread adds to a queue and changes `head` all the time. The
 * other one removes, and changes `tail`. Both read `room`, which never
 * changes. Order the struct so that no thread has to wait for a line only
 * because the other one wrote something else on it. */
#include <stddef.h>
#include "queue.h"

struct queue {
    long head;
    long tail;
    long room;
};

struct places places(void)
{
    return (struct places){offsetof(struct queue, head), offsetof(struct queue, tail),
                           offsetof(struct queue, room), _Alignof(struct queue)};
}
