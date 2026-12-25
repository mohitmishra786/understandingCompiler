# The share of the samples for each instruction of a function.
# Usage: sh lines.sh FUNCTION EVENT PROGRAM [ARGUMENT ...]
function=$1 event=$2 program=$3
shift 2
perf record -q -e "$event" -o perf.data "$@" >/dev/null 2>&1
perf script -i perf.data -F ip,sym 2>/dev/null | awk -v f="$function" '$2 == f { print $1 }' >hits
objdump -d --no-show-raw-insn $(uname -m | sed -n 's/x86_64/-M intel/p') \
    "--disassemble=$function" "$program" >code.txt
awk 'function low(h) { return substr("000" h, length(h) + 1) } # the last three digits
FNR == NR { hit[low($1)]++; all++; next }
/^ +[0-9a-f]+:/ {
    address = $1
    sub(/:/, "", address)
    sub(/^ +[0-9a-f]+:[ \t]*/, "")
    printf "%5.1f%%  %s\n", 100 * hit[low(address)] / all, $0
}' hits code.txt
