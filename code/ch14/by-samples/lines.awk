# Turn the output of `perf script -F ip,sym,srcline` into a sample profile
# for Clang: one function, and how many samples each of its lines has. Lines
# count from the first line of the function.
# Usage: awk -v name=field_length -v first=5 -f lines.awk
$2 == name { mine = 1; next }
mine && match($0, /:[0-9]+/) {
    line = substr($0, RSTART + 1, RLENGTH - 1) - first
    if (line >= 0) {
        count[line]++
        all++
    }
}
{ mine = 0 }
END {
    printf "%s:%d:%d\n", name, all, (0 in count) ? count[0] : 0
    for (line = 0; line < 100; line++)
        if (line in count)
            printf " %d: %d\n", line, count[line]
}
