// ANCHOR: size
struct node {
    node *left, *right;
};

static int size(const node *n)
{
    if (n == nullptr)
        return 0;
    return 1 + size(n->left) + size(n->right);
}
// ANCHOR_END: size

extern "C" int tree_size(const node *n) { return size(n); }
