// ANCHOR: customer
struct customer {
    int id;
    int points;
    char name[40];
    char address[80];
};
// ANCHOR_END: customer

// ANCHOR: split
struct customer_hot {
    int id;
    int points;
};

struct customer_cold {
    char name[40];
    char address[80];
};
// ANCHOR_END: split
long count_rich(const struct customer *c, long n, int limit);
long count_rich_split(const struct customer_hot *c, long n, int limit);
