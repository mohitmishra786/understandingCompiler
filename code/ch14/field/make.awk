# Write lines of eight fields each. Usage:
#   awk -v lines=4000 -v quoted=5 -f make.awk     5 fields of 100 in quotes
#   awk -v lines=4000 -v escaped=100 -f make.awk  fields full of \"
function dice(n) { state = (state * 1103 + 12345) % 1048576; return int(state / 64) % n }
function word(  s, i) {
    s = ""
    for (i = 4 + dice(27); i > 0; i--)
        s = s substr("abcdefghij klmnop", 1 + dice(17), 1)
    return s
}
function field(  s, i) {
    if (dice(100) < escaped) {
        for (i = 0; i < 12; i++)
            s = s "\\\""
        return "\"" s "\""
    }
    s = word()
    return dice(100) < quoted ? "\"" s ",\"" : s
}
BEGIN {
    for (l = 0; l < lines; l++)
        for (f = 1; f <= 8; f++)
            printf "%s%s", field(), f < 8 ? "," : "\n"
}
