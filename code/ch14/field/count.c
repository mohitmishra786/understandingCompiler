/* field_length with a counter in each part, put there by hand. */
#include <stdio.h>
static char text[1 << 20];

// ANCHOR: counted
static long seen[6];

static long field_length(const char *text)
{
    long i = 0;
    seen[0]++;
    for (int quoted = 0;; i++) {
        char c = text[i];
        seen[1]++;
        if (c == '"')
            seen[2]++, quoted = !quoted;
        else if (c == '\\' && text[i + 1])
            seen[3]++, i++;
        else if ((c == ',' && !quoted) || c == '\n' || c == '\0')
            return seen[4]++, i;
        else
            seen[5]++;
    }
}
// ANCHOR_END: counted

int main(int argc, char **argv)
{
    static const char *const name[] = {"calls", "characters", "quotes", "backslashes", "ends", "others"};
    FILE *f = argc > 1 ? fopen(argv[1], "r") : NULL;
    size_t n = f ? fread(text, 1, sizeof text - 1, f) : 0;
    for (size_t at = 0; at < n; at += (size_t)field_length(text + at) + 1)
        ;
    for (int i = 0; i < 6; i++)
        printf("%-12s%8ld\n", name[i], seen[i]);
}
