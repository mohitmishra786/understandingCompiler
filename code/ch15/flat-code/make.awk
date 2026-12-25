# Write a program with `n` functions that all run in turn. Each has a loop,
# two divisions and a few branches. Usage: awk -v n=2000 -f make.awk
BEGIN {
    print "#include <stdio.h>\n#include \"../common/bench.h\""
    for (i = 0; i < n; i++) {
        printf "static int f%d(int x)\n{\n    int s = 0;\n", i
        printf "    for (int i = 0; i < %d; i++)\n        s += x * i ^ i;\n", 3 + i % 3
        printf "    s += x / %d + x %% %d;\n", 7 + i, 11 + i
        printf "    if (s & %d)\n        s = s * %d + x;\n    return s;\n}\n", 1 + i % 8, 3 + i
    }
    printf "static int (*const all[])(int) = {"
    for (i = 0; i < n; i++)
        printf "f%d,", i
    print "};\nenum { N = sizeof all / sizeof *all };\nstatic volatile int sink;"
    print "static void turn(void *p)\n{\n    (void)p;\n    int x = 1;"
    print "    for (int i = 0; i < N; i++)\n        x += all[i](x);\n    sink = x;\n}"
    print "int main(int argc, char **argv)\n{\n    if (argc < 2)\n        bench_header();\n    else\n        bench(argv[1], turn, NULL, N);\n}"
}
