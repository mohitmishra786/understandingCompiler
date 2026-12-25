#include "check.h"
int copy_all(char *, const char *, size_t), copy_checked(char *, const char *, size_t);
struct node { struct node *left, *right; };
int tree_size(const struct node *);

int main(void)
{
    char from[20] = "the same nineteen b", to[20] = "";
    CHECK_SAME(copy_checked(NULL, from, 20), -1, 0);
    CHECK_SAME(copy_checked(to, from, 20), 0, 1);
    CHECK_BYTES(to, from, 20, 1);
    memset(to, 0, 20);
    CHECK_SAME(copy_all(to, from, 20), 0, 2);
    CHECK_BYTES(to, from, 20, 2);
    struct node leaf = {0}, other = {0}, root = {&leaf, &other};
    CHECK_SAME(tree_size(NULL), 0, 0);
    CHECK_SAME(tree_size(&root), 3, 3);
    puts("ok");
}
