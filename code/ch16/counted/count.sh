# Count the instructions of a program, and say who has counted them.
# Usage: sh count.sh PROGRAM [ARGUMENT ...]
who='hardware counter'
n=$(perf stat -x, -e instructions:u -- "$@" 2>&1 >/dev/null |
    awk -F, '/instructions/ { print $1 }')
case $n in
*[!0-9]* | '') # this machine does not show its counters
    who=Cachegrind
    n=$(valgrind --tool=cachegrind --cachegrind-out-file=/dev/null \
        "$@" 2>&1 >/dev/null |
        awk '/I +refs/ { gsub(",", "", $NF); print $NF }') ;;
esac
printf '%-12s %12d instructions, %s\n' "$*" "$n" "$who"
