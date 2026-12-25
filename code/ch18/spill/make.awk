# A function that loads n numbers and then uses them in the opposite order, so that all of
# them are needed at the same time. Usage: awk -v n=20 -f make.awk
BEGIN {
    print "long mix(const volatile long *x)\n{"
    for (i = 0; i < n; i++)
        printf "    long a%d = x[%d];\n", i, i
    printf "    long sum = a%d;\n", n - 1
    for (i = n - 2; i >= 0; i--)
        printf "    sum = (sum %s a%d) * 5;\n", i % 2 ? "^" : "+", i
    print "    return sum;\n}"
}
