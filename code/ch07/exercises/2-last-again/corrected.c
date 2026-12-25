/* Exercise 2: `corrected` ends with a call that cannot become a jump, since
 * the address of `amount` was given away. Change the file so that the call
 * of `price` is a jump again. Both functions are in another file, and they
 * must still be called with the same values. */
int price(int item);
void correct(int *amount);

int corrected(int amount)
{
    correct(&amount);
    return price(amount);
}
