# Build a program of 202 files from nothing, then again after a change of
# one file. Usage: bash times.sh
TIMEFORMAT=%R
lld=-fuse-ld=lld
thin="$lld -Wl,--thinlto-jobs=4"

build() { { time make -s -j4 CC="$1" F="$2" L="$3" >/dev/null; } 2>&1 | tail -1; }
row() { # NAME CC FLAGS LINKFLAGS
    local all one= i
    rm -rf ./*.o prog cache
    all=$(build "$2" "$3" "$4")
    for i in 1 2 3; do
        sed -i "s/^    int t\[8\], s = .*/    int t[8], s = $i;/" part100.c
        one="$one $(build "$2" "$3" "$4")"
    done
    one=$(printf '%s\n' $one | sort -n | sed -n 2p)
    printf '%-24s%7.2f s%10.2f s%8d KB\n' "$1" "$all" "$one" $(($(stat -c %s prog) / 1024))
}

awk -v files=200 -f make.awk
printf '%-24s%9s%12s%11s\n' "" all "one file" size
row "gcc" gcc -O2 ""
row "gcc, LTO" gcc "-O2 -flto=4" ""
row "clang" clang -O2 $lld
row "clang, LTO" clang "-O2 -flto" $lld
row "clang, ThinLTO" clang "-O2 -flto=thin" "$thin"
row "clang, ThinLTO, cache" clang "-O2 -flto=thin" "$thin -Wl,--thinlto-cache-dir=cache"
