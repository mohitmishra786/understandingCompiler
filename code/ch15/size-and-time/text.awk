# Write a text of `words` words. Short words are more frequent than long ones.
function dice(n) { state = (state * 1103 + 12345) % 1048576; return int(state / 64) % n }
BEGIN {
    for (w = 0; w < words; w++) {
        n = 1 + dice(3) + dice(3)
        s = ""
        for (i = 0; i < n; i++)
            s = s substr("etaoinshrdlu", 1 + dice(4) * dice(3) + dice(3), 1)
        printf "%s%s", s, w % 12 == 11 ? ".\n" : " "
    }
}
