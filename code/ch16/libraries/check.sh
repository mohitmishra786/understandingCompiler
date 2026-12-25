#!/bin/sh
# The test in Go passes, and both benchmarks run.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
g++ -std=c++20 -O2 -Wall -Wextra "$here/digits.cc" -lbenchmark -lpthread -o "$work/digits"
"$work/digits" --benchmark_min_time=0.01s 2>/dev/null | grep -q digits_of
cp "$here/digits_test.go" "$work"
cd "$work"
go test -bench . -benchtime 1000x digits_test.go | grep -q BenchmarkDigits
echo ok
