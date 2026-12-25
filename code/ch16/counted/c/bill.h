struct order { int pieces, price, grams; };
int bill(const struct order *o, int n);
int bill_new(const struct order *o, int n);
