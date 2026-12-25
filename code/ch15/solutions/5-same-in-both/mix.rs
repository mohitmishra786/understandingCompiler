// `checked_mul` and `checked_add` ask in every build, and the `?` gives the None on. The
// `*` asks only where the build says so: always in a debug build, never with -O.
fn price(pieces: i32, each: i32) -> Option<i32> {
    pieces.checked_mul(each)?.checked_add(500)
}

fn main() {
    let big = std::hint::black_box(2_000_000);
    println!("{:?} {:?}", price(3, 1200), price(big, 2000));
}
