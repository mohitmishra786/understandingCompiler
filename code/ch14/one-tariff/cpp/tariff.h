#pragma once
// ANCHOR: classes
struct tariff {
    virtual int price(int grams) const = 0;
    virtual ~tariff() = default;
};

struct letter final : tariff {
    int price(int g) const override { return g > 50 ? 190 : 110; }
};
// ANCHOR_END: classes
