# Sample a run of train.c, turn the samples into a profile, and build with
# it. Then compare the time with a build without a profile.
cd ../field
awk -v lines=4000 -v quoted=5 -f make.awk >plain.csv
build() { clang -O2 -gline-tables-only $2 -c c/field.c -o field.o && clang -O2 -I.. bench.c field.o -o "$1"; }
build before -fdebug-info-for-profiling
clang -O2 -gline-tables-only train.c field.o -o train
perf record -q -e task-clock -c 100000 -o perf.data ./train plain.csv 300 >/dev/null 2>&1
perf script -i perf.data -F ip,sym,srcline 2>/dev/null |
    awk -v name=field_length -v first=5 -f ../by-samples/lines.awk >field.prof
cat field.prof
build after -fprofile-sample-use=field.prof
./before
./before "no profile" plain.csv
./after "samples" plain.csv
