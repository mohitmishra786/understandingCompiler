/* first: two loads with a distance of 4 bytes are p[i] and p[i + 1]. The
 * result is a long, so the sum is extended with its sign.
 *
 * second: the loop loads one int in each round and compares it with the
 * number that it keeps from the rounds before. The smaller one stays. If the
 * array is empty the result is 0.
 *
 * third: no jump. The two subtractions and the selection are the distance
 * between two numbers.
 *
 * Common wrong answer for first: p[i] + p[i + 4]. The 4 in the brackets
 * counts bytes, and an int has 4 of them. */
long first(const int *p, long i)
{
    return p[i] + p[i + 1];
}

long second(const int *p, long n)
{
    int smallest = 0;
    for (long i = 0; i < n; i++)
        if (p[i] < smallest)
            smallest = p[i];
    return smallest;
}

int third(int a, int b)
{
    return a > b ? a - b : b - a;
}
