#include "check.h"
#include "../c/field.h"
long ref_field_length(const char *);
long field_length_rs(const char *);

int main(void)
{
    CHECK_SAME(field_length("one,two"), 3, 0);
    CHECK_SAME(field_length("\"a,b\",c"), 5, 1);
    CHECK_SAME(field_length("\\\"a,b"), 3, 2);
    char text[24];
    for (int i = 0; i < 200000; i++) {
        for (int k = 0; k < 23; k++)
            text[k] = "ab,\"\\\n"[random_below(6)];
        text[23] = '\0';
        CHECK_SAME(field_length(text), ref_field_length(text), i);
        CHECK_SAME(field_length_rs(text), ref_field_length(text), i);
    }
    puts("ok");
}
