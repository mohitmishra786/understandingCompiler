/* An optimizer for programs of one block. It reads lines such as `x = y * 3` and `out x`,
 * gives each value a name of its own, and runs the passes that you name: fold, same, dead.
 * Usage: tiny [PASS ...] <PROGRAM */
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
enum { MOST = 1000 };

// ANCHOR: value
struct value {
    char op;       /* + - *, = a copy, # a number, i input, o output */
    int a, b;      /* the values that it uses */
    long number;   /* if op is # */
    char name[16]; /* the name in the source, and which one it is */
    int version;
    int needed;
};
static struct value v[MOST]; /* v[0] stays empty */
static int values = 1;
// ANCHOR_END: value

static int add(char op, const char *name, int a, int b)
{
    struct value *x = &v[values];
    *x = (struct value){.op = op, .a = a, .b = b};
    strcpy(x->name, name);
    for (int i = 1; i < values; i++)
        x->version += strcmp(v[i].name, name) == 0 && v[i].op != 'i';
    x->version += op != 'i';
    if (values++ == MOST - 1)
        exit(1);
    return values - 1;
}

// ANCHOR: which
/* Which value does this name mean here? The last one that has it. */
static int which(const char *name)
{
    for (int i = values - 1; i > 0; i--)
        if (strcmp(v[i].name, name) == 0)
            return i;
    int new = add(isdigit(name[0]) ? '#' : 'i', name, 0, 0);
    v[new].number = atol(name);
    return new;
}
// ANCHOR_END: which

static void read_program(void)
{
    char line[100], name[16], a[16], b[16], op;
    while (fgets(line, sizeof line, stdin)) {
        int n = sscanf(line, "%15s = %15s %c %15s", name, a, &op, b);
        if (n == 4) {
            int left = which(a), right = which(b);
            add(op, name, left, right);
        } else if (n == 2)
            add('=', name, which(a), 0);
        else if (sscanf(line, "out %15s", a) == 1)
            add('o', "out", which(a), 0);
    }
}

// ANCHOR: follow
/* If an operand is a copy, use the original. */
static void follow(struct value *x)
{
    while (v[x->a].op == '=')
        x->a = v[x->a].a;
    while (v[x->b].op == '=')
        x->b = v[x->b].a;
}
// ANCHOR_END: follow

// ANCHOR: fold
/* Compute what is known. */
static void fold(void)
{
    for (int i = 1; i < values; i++) {
        struct value *x = &v[i];
        follow(x);
        if (v[x->a].op != '#' || v[x->b].op != '#')
            continue;
        long a = v[x->a].number, b = v[x->b].number;
        x->number = x->op == '+' ? a + b : x->op == '-' ? a - b : a * b;
        x->op = '#', x->a = x->b = 0;
    }
}
// ANCHOR_END: fold

// ANCHOR: same
static int equal(const struct value *x, const struct value *y)
{
    if (x->op != y->op || !x->op || strchr("=io", x->op))
        return 0;
    if (x->op == '#')
        return x->number == y->number;
    return x->a == y->a && x->b == y->b;
}

/* A value that was computed before becomes a copy of the first one. */
static void same(void)
{
    for (int i = 1; i < values; i++) {
        follow(&v[i]);
        for (int k = 1; k < i; k++)
            if (equal(&v[i], &v[k])) {
                v[i].op = '=', v[i].a = k, v[i].b = 0;
                break;
            }
    }
}
// ANCHOR_END: same

// ANCHOR: dead
/* From the end to the start: what does an output need? */
static void dead(void)
{
    for (int i = 1; i < values; i++)
        v[i].needed = v[i].op == 'o';
    for (int i = values - 1; i > 0; i--)
        if (v[i].needed)
            v[v[i].a].needed = v[v[i].b].needed = 1;
        else
            v[i].op = 0;
}
// ANCHOR_END: dead

static void print_operand(const struct value *x)
{
    if (x->op == '#')
        printf("%ld", x->number);
    else
        printf("%s%d", x->name, x->version);
}

static void print_line(const struct value *x)
{
    if (!x->op || x->op == 'i' || isdigit(x->name[0]))
        return;
    if (x->op == 'o')
        printf("  out ");
    else
        printf("  %s%d = ", x->name, x->version);
    print_operand(x->op == '#' ? x : &v[x->a]);
    if (x->b) {
        printf(" %c ", x->op);
        print_operand(&v[x->b]);
    }
    putchar('\n');
}

static void print_program(const char *title)
{
    printf("%s:\n", title);
    for (int i = 1; i < values; i++)
        print_line(&v[i]);
}

int main(int argc, char **argv)
{
    read_program();
    print_program("names");
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "fold") == 0)
            fold();
        else if (strcmp(argv[i], "same") == 0)
            same();
        else if (strcmp(argv[i], "dead") == 0)
            dead();
        print_program(argv[i]);
    }
}
