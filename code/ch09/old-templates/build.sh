#!/bin/sh
# Build the table of primes with templates (old) and with a constexpr function
# (new), 5 times each, and print the median in milliseconds.
set -eu
now() { date +%s%N; }
median() { # command...
    for run in 1 2 3 4 5; do
        start=$(now); "$@" > log 2>&1 || { cat log; exit 1; }; end=$(now)
        echo $(((end - start) / 1000000))
    done | sort -n | sed -n 3p
}
printf '%-8s %8s %8s %8s\n' ms numbers old new
for pair in 256:15 1000:31 4000:63; do
    size=${pair%:*} root=${pair#*:}
    for cc in g++ clang++; do
        old=$(median $cc -std=c++20 -O2 -DSIZE=$size -DROOT=$root -c cpp/old.cc)
        new=$(median $cc -std=c++20 -O2 -DSIZE=$size -c cpp/new.cc)
        printf '%-8s %8s %8s %8s\n' $cc $size "$old" "$new"
    done
done
