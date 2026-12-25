# The size of the program and the median time for the primes below 20,000,000, in each
# mode of the three languages. Usage: bash times.sh
TIMEFORMAT=%U
report() { # LABEL
    size=$(($(stat -c %s primes) / 1000))
    time=$(for i in $(seq 11); do { time ./primes 20000000 >/dev/null 2>&1; } 2>&1; done |
        sort -n | sed -n '1p;6p;11p' | tr '\n' ' ')
    printf '%-34s%6d kB  %s\n' "$1" "$size" "$time"
}
rust() { rustc "$@" rust/primes.rs -o primes && report "rustc $*"; }
rust
rust -C opt-level=1
rust -O
rust -O -C overflow-checks=on
rust -C opt-level=z
rust -O -C lto=fat -C strip=symbols
golang() { go build "$@" -o primes go/primes.go && report "go build $*"; }
golang
golang '-gcflags=-N -l'
golang '-ldflags=-s -w'
for mode in debug safe fast small; do
    zig build-exe -O $mode --cache-dir cache zig/primes.zig -femit-bin=primes
    report "zig -O $mode"
done
