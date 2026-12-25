# Time field_length on plain.csv: without a profile, with the profile of
# plain.csv, and with the profile of escaped.csv. Usage: sh times.sh gcc
cc=$1
awk -v lines=4000 -v quoted=5 -f make.awk >plain.csv
awk -v lines=2000 -v escaped=100 -f make.awk >escaped.csv
use=-fprofile-use
[ "$cc" = clang ] && use=-fprofile-use=field.profdata

time_it() { # LABEL FLAGS
    $cc -O2 $2 -c c/field.c -o field.o
    $cc -O2 bench.c field.o -o bench
    ./bench "$cc, $1" plain.csv
}
train() { # FILE
    rm -f ./*.gcda ./*.profraw
    $cc -O2 -fprofile-generate -c c/field.c -o field.o
    $cc -O2 -fprofile-generate train.c field.o -o train
    ./train "$1" >/dev/null
    [ "$cc" = gcc ] || llvm-profdata merge ./*.profraw -o field.profdata
}
time_it "no profile" ""
train plain.csv
time_it "right profile" "$use"
train escaped.csv
time_it "wrong profile" "$use"
