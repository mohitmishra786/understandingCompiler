#include "check.h"
int seconds(int), ref_seconds(int), seconds_rs(int);
void act(int);
void stop(void), get_ready(void), drive(void), brake(void), call_service(void);
static int done = -1;
void stop(void) { done = 0; }
void get_ready(void) { done = 1; }
void drive(void) { done = 2; }
void brake(void) { done = 3; }
void call_service(void) { done = 4; }

int main(void)
{
    for (int light = -100; light < 100; light++) {
        if (light >= 0 && light < 4) {
            CHECK_SAME(seconds(light), ref_seconds(light), light);
            CHECK_SAME(seconds_rs(light), ref_seconds(light), light);
        }
        done = -1;
        act(light);
        CHECK_SAME(done, light >= 0 && light < 5 ? light : -1, light);
    }
    puts("ok");
}
