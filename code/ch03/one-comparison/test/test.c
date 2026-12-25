#include "check.h"
#include <stdbool.h>
bool is_teen(int), ref_is_teen(int), is_teen_rs(int);

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        int age = i % 2 ? (int)check_input(i) : random_below(60) - 20;
        CHECK_SAME(is_teen(age), ref_is_teen(age), age);
        CHECK_SAME(is_teen_rs(age), ref_is_teen(age), age);
    }
    puts("ok");
}
