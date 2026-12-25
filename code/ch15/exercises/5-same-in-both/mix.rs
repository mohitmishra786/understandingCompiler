// Exercise 5: this program stops in a debug build and prints a wrong price in a release
// build. An order can be too large for an i32, and then the answer shall be None, in
// both builds. Change only `price`.
fn price(pieces: i32, each: i32) -> Option<i32> {
    Some(pieces * each + 500)
}

fn main() {
    let big = std::hint::black_box(2_000_000);
    println!("{:?} {:?}", price(3, 1200), price(big, 2000));
}
