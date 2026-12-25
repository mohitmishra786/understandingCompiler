/* The number passes through hide(), so the compiler cannot know that it is the same in
 * every round. The result passes through use(), so somebody needs it. A common mistake is
 * to use only the result: then one call is enough for all rounds. */
__attribute__((const)) int work(int n);

static inline int hide(int x)
{
    __asm__ volatile("" : "+r"(x));
    return x;
}

static inline void use(int x)
{
    __asm__ volatile("" : : "r"(x));
}

void measure(int rounds)
{
    for (int i = 0; i < rounds; i++)
        use(work(hide(1000)));
}
