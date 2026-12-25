extern "C" {
    fn celsius(raw: i32) -> i32;
}

fn main() {
    let best = (0..1000).step_by(7).map(|raw| unsafe { celsius(raw) }).max();
    println!("{}", best.unwrap());
}
