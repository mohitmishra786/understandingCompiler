#include "tariff.h"

int total(const tariff &t, const int *weight, int n);
int total_letters(const letter &t, const int *weight, int n);

extern "C" int total_c(const int *weight, int n) { return total(letter(), weight, n); }
extern "C" int letters_c(const int *weight, int n) { return total_letters(letter(), weight, n); }
