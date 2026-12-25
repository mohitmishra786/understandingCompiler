/* Two threads draw a million tickets each. What is the last number? */
#include <pthread.h>
#include <stdio.h>
int next_ticket(void);

static void *draw(void *p)
{
    for (int i = 0; i < 1000000; i++)
        next_ticket();
    return p;
}

int main(void)
{
    pthread_t other;
    pthread_create(&other, NULL, draw, NULL);
    draw(NULL);
    pthread_join(other, NULL);
    printf("the next ticket is %d\n", next_ticket());
}
