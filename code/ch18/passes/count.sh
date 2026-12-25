# How many passes does Clang run over one small function, and which ones most often?
clang -O2 -mllvm -opt-bisect-limit=-1 -c water.c 2>&1 | grep -c 'running pass'
clang -O2 -mllvm -opt-bisect-limit=-1 -c water.c 2>&1 |
    awk '/running pass/ { n[$5]++ } END { for (p in n) if (n[p] > 2) print n[p], p }' | sort -k1,1nr -k2
