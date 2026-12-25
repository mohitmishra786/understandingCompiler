# Turn the output of `perf script -F ip,sym` into one line for each stack: the
# functions from the outside to the inside, and the number of samples.
# ANCHOR: fold
NF == 0 {
    if (stack != "")
        count[stack]++
    stack = ""
    next
}
{ stack = $2 (stack == "" ? "" : ";" stack) }
END {
    if (stack != "")
        count[stack]++
    for (s in count)
        print s, count[s]
}
# ANCHOR_END: fold
