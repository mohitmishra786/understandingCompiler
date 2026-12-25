struct Tariff {
    virtual int price(int cents) const = 0;
};
struct Plain final : Tariff {
    int price(int cents) const override { return cents + cents / 4; }
};
struct Reduced final : Tariff {
    int price(int cents) const override { return cents / 2; }
};
