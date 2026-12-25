// Print the slot of the smallest i32.
#[path = "rust/slot.rs"]
mod slot;

fn main() {
    let smallest = std::hint::black_box(i32::MIN);
    println!("{}", slot::slot(smallest));
}
