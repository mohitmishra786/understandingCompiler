# The size of three libraries, with the rules of Clang and with a learned model. The Clang of
# this book has no model inside. The one that the Chromium project builds has two, for its
# programs on phones. This script loads that compiler and the sources of the libraries (150 MB).
set -eu
clang=clang-llvmorg-24-init-22876-g87a9299d-6
get() { curl -fsSL --retry 5 -A curl "$1" -o "$2" && echo "$3  $2" | sha256sum -c --quiet -; }
bucket=https://commondatastorage.googleapis.com/chromium-browser-clang/Linux_x64
get $bucket/$clang.tar.xz clang.tar.xz 0535f4f888d7eaeff6593b493d9e68a5400e540dfd5448074bdc630fef3224a9
get https://www.lua.org/ftp/lua-5.4.8.tar.gz lua.tar.gz 4f18ddae154e793e46eeab727c59ef1c0c0c2b744e7b94219710d76f530629ae
get https://github.com/madler/zlib/releases/download/v1.3.1/zlib-1.3.1.tar.gz zlib.tar.gz 9a93b2b7dfdac77ceba5a558a580e74667dd6fede4585b91eefb60f03b72df23
get https://www.sqlite.org/2025/sqlite-amalgamation-3500400.zip sqlite.zip 1d3049dd0f830a025a53105fc79fd2ab9431aea99e137809d064d8ee8356b032
mkdir learned && tar xf clang.tar.xz -C learned && tar xf lua.tar.gz && tar xf zlib.tar.gz
python3 -m zipfile -e sqlite.zip .
apt-get update -qq && apt-get install -y -qq libc6-dev-arm64-cross >/dev/null 2>&1

size_of() { # OPTIONS -- FILES
    options= && while [ "$1" != -- ]; do options="$options $1"; shift; done; shift
    for file in "$@"; do
        learned/bin/clang --target=aarch64-linux-gnu -isystem /usr/aarch64-linux-gnu/include -w -Oz $options \
            -I "$(dirname "$file")" -c "$file" -o part.o
        size -A part.o
    done | awk '$1 ~ /^.text/ { n += $2 } END { print n }'
}
model="-mllvm -enable-ml-inliner=release -mllvm -ml-inliner-model-selector"
compare() { # NAME FILES
    name=$1 && shift
    rules=$(size_of -- "$@")
    learned=$(size_of $model=arm32-size -- "$@")
    awk -v n="$name" -v r="$rules" -v l="$learned" \
        'BEGIN { printf "%-8s %8d %8d %+6.2f%%\n", n, r, l, 100 * (l - r) / r }'
}
echo "library     rules  learned"
compare Lua lua-5.4.8/src/l*.c
compare zlib zlib-1.3.1/[a-fi-z]*.c
compare SQLite sqlite-amalgamation-3500400/sqlite3.c
