#include <string.h>

// ANCHOR: text
int label_width(int copies)
{
    return copies * (int)strlen("fragile");
}

static int code_of(const char *country)
{
    if (strcmp(country, "de") == 0)
        return 49;
    if (strcmp(country, "fr") == 0)
        return 33;
    return 0;
}

int dial_france(int number)
{
    return code_of("fr") * 1000 + number;
}
// ANCHOR_END: text

// ANCHOR: changed
int label_width_of(const char *label, int copies)
{
    int width = 0;
    for (int i = 0; i < copies; i++)
        width += (int)strlen(label);
    return width;
}
// ANCHOR_END: changed
