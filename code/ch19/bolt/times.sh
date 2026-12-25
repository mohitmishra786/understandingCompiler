# The median time of 15 runs in milliseconds, for the program before and after BOLT.
sh again.sh >/dev/null
for p in parcels faster; do
    for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15; do
        start=$(date +%s%N); ./$p >/dev/null; echo $((($(date +%s%N) - start) / 1000000))
    done | sort -n | awk -v p=$p '{ t[NR] = $1 } END { printf "%-8s %4d ms\n", p, t[8] }'
done
