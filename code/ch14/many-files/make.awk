# Write `files` C files with 20 functions each. Every function calls two of
# the next file, so nothing is unused. Usage: awk -v files=200 -f make.awk
function part(f,  name, k) {
    name = sprintf("part%03d.c", f)
    for (k = 0; k < 20; k++)
        printf "int f%d_%d(int);\n", f + 1, k > name
    for (k = 0; k < 20; k++) {
        printf "int f%d_%d(int x)\n{\n    int t[8], s = 0;\n", f, k > name
        printf "    for (int i = 0; i < 8; i++)\n        t[i] = x * %d + i;\n", f + k > name
        printf "    for (int i = 0; i < 8; i++)\n        s += t[i] %% %d;\n", k + 3 > name
        printf "    return s > %d ? f%d_%d(s) : f%d_%d(x);\n}\n", k * 9, f + 1, k, f + 1, (k + 1) % 20 > name
    }
    close(name)
}
BEGIN {
    for (f = 0; f < files; f++)
        part(f)
    printf "int main(int n, char **v)\n{\n    (void)v;\n    int s = 0;\n" > "main.c"
    for (k = 0; k < 20; k++) {
        printf "int f%d_%d(int x)\n{\n    return x + %d;\n}\n", files, k, k > "last.c"
        printf "    int f0_%d(int);\n    s += f0_%d(n);\n", k, k > "main.c"
    }
    printf "    return s & 1;\n}\n" > "main.c"
}
