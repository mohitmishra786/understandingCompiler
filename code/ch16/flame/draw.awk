# Draw folded stacks as text. Each row is one level of calls, and the width of a
# function is its share of the samples. Usage: sort stacks | awk -f draw.awk
{
    n = $NF
    sub(/ [0-9]+$/, "")
    depth = split($0, name, ";")
    for (d = 1; d <= depth; d++) {
        path = d == 1 ? name[1] : path ";" name[d]
        if (!(path in width)) {
            start[path] = all
            level[++paths] = d
            order[paths] = path
            label[path] = name[d]
        }
        width[path] += n
        deepest = d > deepest ? d : deepest
    }
    all += n
}
END {
    for (d = deepest; d >= 1; d--) {
        row = sprintf("%72s", "")
        for (i = 1; i <= paths; i++) {
            p = order[i]
            from = int(start[p] * 72 / all)
            cells = int((start[p] + width[p]) * 72 / all) - from
            if (level[i] != d || cells < 3)
                continue
            text = substr(label[p] "------------------------------------------------------------------------", 1, cells - 2)
            row = substr(row, 1, from) "[" text "]" substr(row, from + cells + 1)
        }
        sub(/ +$/, "", row)
        print row
    }
}
