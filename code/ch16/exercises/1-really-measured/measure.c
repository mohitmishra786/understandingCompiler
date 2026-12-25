/* Exercise 1: measure() has to call work(1000) once in each round. `const` promises that
 * the result of work depends on the number alone, and so the compiler removes the calls.
 * Keep this line, and make the compiler call. */
__attribute__((const)) int work(int n);

void measure(int rounds)
{
    for (int i = 0; i < rounds; i++)
        work(1000);
}
