/* Exercise 3: a machine becomes a little slower with every measurement, by the same amount
 * each time. In the order A B A B A B every B comes one place later than its A, so B seems
 * to be slower. Find an order in which A and B pay the same. Every group of four has to
 * contain two of each. Return 1 if measurement i belongs to B. */
int is_b(int i)
{
    return i % 2;
}
