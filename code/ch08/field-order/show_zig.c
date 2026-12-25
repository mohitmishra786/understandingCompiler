#include <stdio.h>
size_t size_zig(void), offset_zig(size_t field);

int main(void)
{
    printf("Zig  Ticket  %zu bytes: paid %zu, price %zu, used %zu, seat %zu\n",
           size_zig(), offset_zig(0), offset_zig(1), offset_zig(2), offset_zig(3));
}
