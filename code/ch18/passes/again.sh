# Optimize every C file in a folder with -O2, and then its LLVM IR a second time. How many
# files have another number of instructions afterwards? Usage: sh again.sh FOLDER
work=$(mktemp -d)
for file in $(find "$1" -path '*/c/*.c' | sort); do
    clang -std=gnu17 -O2 -I "$(dirname "$file")" -I "$1/common" -S -emit-llvm "$file" -o "$work/1.ll" 2>/dev/null || continue
    opt -S -O2 "$work/1.ll" -o "$work/2.ll"
    echo "$(grep -c '^  ' "$work/1.ll") $(sed 1,2d "$work/2.ll" | grep -c '^  ')"
done | awk '$1 != $2 { changed++ } END { printf "%d files, %d changed\n", NR, changed }'
