# For n values at the same time: how many does the code write into its frame, and how many
# does it read back? Usage: sh count.sh COMPILER
# On Arm64 the registers x19 to x30 are not counted, because they are saved for the caller.
for n in 8 12 14 16 20 24 28 32; do
    awk -v n=$n -f make.awk >mix.c
    $1 -O2 -c mix.c -o mix.o
    objdump -d --no-show-raw-insn $(uname -m | sed -n 's/x86_64/-M intel/p') mix.o |
        awk -v n=$n -v cc=$1 '
            /mov +QWORD PTR \[rsp/ { written++; next }
            /QWORD PTR \[rsp/ { back++; next }
            /\[sp/ { pair = ($3 ~ /^x(.|1[0-8]),$/) + ($4 ~ /^x(.|1[0-8]),$/) }
            /\tst.*\[sp/ { written += pair }
            /\tld.*\[sp/ { back += pair }
            END { printf "%-5s %2d values: %2d written, %2d read back\n", cc, n, written, back }'
done
