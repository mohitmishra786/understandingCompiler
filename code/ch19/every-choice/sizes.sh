# The size of shop.c for each of the 16 ways to expand or call its four functions, and the size
# that the compiler finds with its own rules. Usage: sh sizes.sh COMPILER
size_of() { "$@" -Oz -c shop.c -o shop.o && size -A shop.o | awk '$1 ~ /^.text/ { n += $2 } END { print n }'; }
for a in CALL EXPAND; do for b in CALL EXPAND; do for c in CALL EXPAND; do for d in CALL EXPAND; do
    echo "$(size_of "$1" -DA=$a -DB=$b -DC=$c -DD=$d) tax=$a digits=$b pad=$c total=$d"
done; done; done; done | sort -n >all.txt
sed -n '1p;$p' all.txt | sed 's/ /  /'
echo "$(size_of "$1" -DA=static -DB=static -DC=static -DD=static)  by the rules of the compiler"
