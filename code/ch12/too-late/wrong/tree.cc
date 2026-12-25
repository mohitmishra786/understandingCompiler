#include <cstdio>

// ANCHOR: size
struct node {
    node *left = nullptr, *right = nullptr;
    int size() const;
};

int node::size() const
{
    if (this == nullptr)
        return 0;
    return 1 + left->size() + right->size();
}
// ANCHOR_END: size

int main()
{
    node leaf, other, root;
    root.left = &leaf, root.right = &other;
    std::printf("%d nodes\n", root.size());
}
