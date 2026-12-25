/* The variable whose address goes to `correct` moves into a function of its
 * own. When that function returns, its frame is gone, and with it every
 * reason to keep the frame of `corrected` until `price` is done.
 *
 * `noinline` is for Clang. Without it Clang puts the body back, the variable
 * is in the frame of `corrected` again, and the jump becomes a call. GCC
 * 16.2 remembers that the life of the variable has ended, and jumps anyway.
 * For GCC even a pair of braces around the variable would do.
 *
 * `musttail` from section 7.8 works in both compilers as well. */
int price(int item);
void correct(int *amount);

__attribute__((noinline)) static int after_correction(int amount)
{
    correct(&amount);
    return amount;
}

int corrected(int amount)
{
    return price(after_correction(amount));
}
