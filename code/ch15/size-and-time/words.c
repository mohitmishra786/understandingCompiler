/* Count the words of a text and print the most frequent ones. */
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
enum { SLOTS = 1 << 16, LONGEST = 24 };
struct word { char text[LONGEST]; int count; };
static struct word table[SLOTS];

static unsigned hash(const char *s)
{
    unsigned h = 2166136261u;
    while (*s)
        h = (h ^ (unsigned char)*s++) * 16777619u;
    return h;
}

static struct word *find(const char *s)
{
    unsigned at = hash(s) % SLOTS;
    while (table[at].count && strcmp(table[at].text, s) != 0)
        at = (at + 1) % SLOTS;
    return &table[at];
}

static const char *next_word(const char *p, char *out)
{
    int n = 0;
    while (*p && !isalpha((unsigned char)*p))
        p++;
    for (; isalpha((unsigned char)*p); p++)
        if (n < LONGEST - 1)
            out[n++] = (char)tolower((unsigned char)*p);
    out[n] = '\0';
    return p;
}

static void count_words(const char *p)
{
    char s[LONGEST];
    while (p = next_word(p, s), *s) {
        struct word *w = find(s);
        if (w->count++ == 0)
            strcpy(w->text, s);
    }
}

static int more(const void *a, const void *b)
{
    const struct word *x = a, *y = b;
    return x->count != y->count ? (y->count > x->count) - (y->count < x->count)
                                : strcmp(x->text, y->text);
}

int main(int argc, char **argv)
{
    static char text[1 << 22];
    size_t n = fread(text, 1, sizeof text - 1, stdin);
    text[n] = '\0';
    for (int r = argc > 1 ? atoi(argv[1]) : 1; r > 0; r--) {
        memset(table, 0, sizeof table);
        count_words(text);
        qsort(table, SLOTS, sizeof *table, more);
    }
    for (int i = 0; i < 3; i++)
        printf("%d %s\n", table[i].count, table[i].text);
}
