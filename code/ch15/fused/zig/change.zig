export fn change_zig(pieces: f64, price: f64, paid: f64) f64 {
    return paid - pieces * price;
}
