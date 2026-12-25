// How many primes are below n?
fn main() {
    let n: usize = std::env::args().nth(1).map_or(100, |a| a.parse().unwrap());
    let mut hit = vec![false; n];
    let mut count = 0;
    for i in 2..n {
        if hit[i] { continue; }
        count += 1;
        let mut k = i * i;
        while k < n {
            hit[k] = true;
            k += i;
        }
    }
    println!("{count}");
}
