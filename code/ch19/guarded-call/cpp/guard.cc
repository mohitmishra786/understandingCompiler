#include "guard.h"

// ANCHOR: virtual
/* A virtual call. There are only two classes in this file. */
extern "C" int price_virtual(const Tariff &t, int cents)
{
    return t.price(cents);
}
// ANCHOR_END: virtual

// ANCHOR: guarded
/* `final` says that no other class can stand behind a Plain. So the question for the type is one
 * comparison with the address of a table. */
extern "C" int price_guarded(const Tariff &t, int cents)
{
    if (auto *p = dynamic_cast<const Plain *>(&t))
        return p->price(cents);
    return t.price(cents);
}
// ANCHOR_END: guarded

extern "C" int check_guard(int cents)
{
    Plain plain;
    Reduced reduced;
    return price_guarded(plain, cents) == cents + cents / 4 && price_guarded(reduced, cents) == cents / 2 &&
           price_virtual(plain, cents) == cents + cents / 4 && price_virtual(reduced, cents) == cents / 2;
}
