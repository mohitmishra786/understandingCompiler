extern "C" double change_cpp(double pieces, double price, double paid)
{
    return paid - pieces * price;
}
