// ANCHOR: node
struct node {
    struct node *next;
    long value;
};
// ANCHOR_END: node
long sum_list(const struct node *p);
long sum_array(const long *x, long n);
