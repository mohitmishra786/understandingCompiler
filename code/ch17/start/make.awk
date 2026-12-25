# A library with n functions, and a program that has a call for each one. It makes only the
# first. Usage: awk -v n=5000 -f make.awk
BEGIN {
    for (i = 0; i < n; i++)
        printf "int a_function_with_a_long_name_%d(int x) { return x + %d; }\n", i, i >"many.c"
    for (i = 0; i < n; i++)
        printf "int a_function_with_a_long_name_%d(int);\n", i >"calls.c"
    print "int main(int argc, char **argv) {\n    (void)argv;\n    int x = 0;" >"calls.c"
    for (i = 0; i < n; i++)
        printf "    if (argc > %d) x = a_function_with_a_long_name_%d(x);\n", i, i >"calls.c"
    print "    return x;\n}" >"calls.c"
}
