# A pointer that has gone too far

## Question

`start + len < start` should catch a length so large that the address wraps
around. Clang warns about it. What happens to the test?

## Hint

To where may a pointer point?

## Explanation

C allows a pointer into an object and one place behind its last element. Any other
sum has no defined result. So Clang 23.1.8 takes the comparison as always false.
GCC 16.2 changes it into a test for a `len` that is negative if you read it as a
signed number.

The version in `c/` asks how much room is left. `end - start` is always
defined, and `len` is compared with it as a number.

## Answer

It is removed or changed. Compare lengths, not addresses.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtUcFOwzAM%2FZWncOlGt9EiARobSNw4ceFGpy1K0jZS50xJKiSm%2FTtu12lwQUKQXPLsZ%2Fv5ZS%2BCCcE6CmL%2BthdWi3mWikZS1crKiLlQIhXBtV514MKSalptsAhRa1NO64eCCpqN8RwQawNvlPMaloJlliv74JYncLNHvJ4BDOkAGbHhx2aK8ayg9ZNzDUobQ6JYUISqpcc4ROljimA%2FzDqiMZTia5rrRwXtCwIfWyLp%2BbjsmFigRyOwRIm65cEcrmKNdy93LMC7lnQ%2FHcPxJraecHV%2FDA3wW9Nlp57zh4LYHeW2O9sYf3ZQqCq7yTnldvForZi85JiwaUuV3YpDeuKpzun8Orv7gbw60fNff8w%2FODrsP%2BydHGtGCXMwGcz9ixMrvp9Jw9Db)
