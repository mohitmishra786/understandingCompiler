# Which options of -O3 does a file need? Usage: sh which.sh rain.c
# Start with all of them, and drop each one that is not missed.
sh flags.sh 2 >O2
sh flags.sh 3 >O3
need="$(diff O2 O3 | sed -n 's/^> //p') -fvect-cost-model=dynamic"
gcc -O3 -S -o O3.s "$1"
for option in $need; do
    less=$(echo $need | tr ' ' '\n' | grep -v -x -e "$option")
    gcc -O2 $less -S -o new.s "$1" 2>/dev/null
    cmp -s O3.s new.s && need=$less
done
echo "-O3 for $1 is -O2 and:" $need
gcc -O2 $need -S -o new.s "$1"
cmp O3.s new.s && echo "the code is the same"
