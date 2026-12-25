/* Calls with_tax with a known value in rbx and looks at it afterwards. */
#include "check.h"
long tax(long price) { return price / 5; }

long call_and_check(long price, long *kept);
__asm__(".globl call_and_check\n"
        "call_and_check:\n"
        "    push %rbx\n"
        "    push %rsi\n"
        "    push %rsi\n"
        "    mov $12345, %rbx\n"
        "    call with_tax\n"
        "    pop %rsi\n"
        "    pop %rsi\n"
        "    mov %rbx, (%rsi)\n"
        "    pop %rbx\n"
        "    ret\n");

int main(void)
{
    for (int i = 0; i < CHECK_RANDOM; i++) {
        long price = (int)check_input(i), kept = 0;
        CHECK_SAME(call_and_check(price, &kept), price + price / 5, price);
        if (kept != 12345) {
            printf("rbx was 12345 before the call and %ld after it\n", kept);
            return 1;
        }
    }
    return 0;
}
