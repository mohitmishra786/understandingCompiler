#include "check.h"
#include <stdbool.h>
bool translate_now(long calls, long slow, long fast, long make);

int main(void)
{
    for (int t = 0; t < 2000; t++) {
        long fast = 1 + random_below(50), slow = fast + 1 + random_below(500), make = 1 + random_below(200000);
        long cost = 0;
        bool translated = false;
        for (long calls = 0; calls < 3000; calls++) {
            if (!translated && translate_now(calls, slow, fast, make))
                translated = true, cost += make;
            cost += translated ? fast : slow;
            long never = (calls + 1) * slow, first = make + (calls + 1) * fast;
            long best = never < first ? never : first;
            if (cost > 2 * best + slow) {
                printf("slow %ld, fast %ld, make %ld: %ld calls cost %ld, and %ld was possible\n", slow, fast,
                       make, calls + 1, cost, best);
                return 1;
            }
        }
    }
    puts("ok");
}
