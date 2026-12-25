fn dayPrice(cents_per_second: i32) i32 {
    return cents_per_second * 60 * 60 * 24;
}
export const price: i32 = dayPrice(30_000);
