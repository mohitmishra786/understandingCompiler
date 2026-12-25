# A search that leaves the array

## Question

`find_broken` works for all tests with keys that are in the array. For which
key does it read memory that does not belong to the array?

## Hint

Search for a number that is smaller than the first element, with paper and
pencil. What is `high` at the end?

## Explanation

`high` is the last position that is still possible. If the key is smaller than
the first element, the search ends at position 0 and sets `high = 0 - 1`. The
type `size_t` is unsigned, so the result is not -1. It is the largest number
that fits into 64 bits. The condition `low <= high` is then true, and the
search goes on outside of the array. An empty array has the same problem
at once, because `size - 1` wraps around.

The repaired version uses the position behind the last possible one. Then the
part still to be searched is empty when `low == high`, and nothing has to go
below zero.

The first wrong position is `2^63 - 1`. Four times this number is too large
for 64 bits, and what is left of it is the address in front of the array. So
the first wrong read goes unnoticed. The crash comes later.

Rust and Go check the index before each load, also in the listings here. Zig
does it in the modes Debug and ReleaseSafe. The Zig listing is from
ReleaseFast, which has no check. Go uses signed numbers for lengths, where -1
is an ordinary value.

`crash.c` runs the broken search. `crash.gdb` shows the variables at the
moment of the crash.

## Answer

For every key below the first element, and for every key when the array is
empty.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrVVl1vq0YQ%2FStTrhqBDY6xr5IK22mlq6ovVVM1lfpgLGuD13gVWOiy1Pcm1%2F%2B9M7tgg5svqX0pDwbvzgw7c86c4cmpeFWJQlZOtHxyxMaJQt%2FJmExrlnInchLHd6qiVgn9%2BSBkktUbDvNKbzZ8O9rdxDKWlwP4QxUyhW2hgEngeam%2FAFOK4a%2Fc2GV44F%2FgnmfFHvSOw1aoSgPPeM6lHsHgMpaZCSHkZn2vigcu3QSPpUFIDQPmQyUe%2BVqbm28WMaAXy6dYAl7NLoVfwNiHnUh3%2BETLEEA4s1b7ncg4uGQ1XxgbD5oAnSC52GzQbGENh43dJUxmJ1OxBZctreUKFovmNNC5FNe1khREpp61fDHA%2FBl%2Fm0tzmOExB7p4VvG%2BcZNvY33K%2BGBvzVkCWj40mP2OMBAoCUJWyIzQwboadEqmNGxVkZtD1CXowof7WoMsNDBty3uG2n8F1zNQvY2UBco1YQL697%2FC61WssAGTIi%2BxGurUpE6ShlcT3CpKbbvXCW4nEGBfLpLw2jn4rV1CzTyZht%2B9YrxqzSe93ld1pbvtX1cc0CeKkryMolu14UrIdEZ02krLARbBxVJMJyufChQBPnoQ3MCtefO8JtxuWiAzrsHNa0MDH%2BjB4oyNh5Rgoww1wPN6fDjRocsGCvR%2BKuRMJzs4YjnCbNwLgrMbkq42wyj68c%2BaZbC4abG5K3LuWn%2FPf8npZ1RW8jnnxYsOPynONFfk06NHx%2BHQY8ovheRNP39YymKdI3aYUSzL%2Bh5qWbEtB%2F4ZQ0qInU%2BxAw1Ma1W5ZQSDpmOnE9uuEdS2XXvQiauPbWEMxIYBVSYSHkUkEWvF9msSDIxp43gmgjfKWbkulBuEPnwVX0EAqyia9wqtVRiOx%2BMzqnYIOu0RNC269CxZ8oDriK%2BQVBKRlwXKWOxscx07RvQu0yKShZCZoMJta5k0tIXlCjWKCkGKaB49o1qYeawNPw0kkVErIibzaIdGW5%2BTsY51gzUaYwi3ph80Gh7niGfNqr0gJjZOCcP2OpeoyO7FuiGe3X3WYd6zPyedXceZzepMH616NLOLxCb7c9ShhmKmXFRc17NnpuSlKckM73O4pvtw2CbEaCtnD9w9Flc2mZOnoG2FYGISrQs6LQXmbhFwpzAA4XXOZT0Joqi1CSbezKzMW6eBHE7t2ukssd4zRBO9grBdQUUnvxs8P1xc0PO3Uyq7%2BUeY4crl1MPA8hSmCbRoDRDOqdduHjqh08K8ztLLNsTMLH6zABOiE7JkUiQu0nR0VyoKLI2DT%2Fa%2BsfbO33GCidx%2BJa9MurFTPMTOaw2WZuHkqt9gnfb62GuvR5F2%2B6uj8ctVRzpOavG90Y9WLf5ipjcaVaE5PzttEPNOO0br3zX47Xv%2F5dyHXje9MeT%2Fod9mmr9jgMs6y9rPLf7ZaFGrv1hZEuDlYPW2BHf0twlMpzRIlMvxaET2dtx6ntHZH5ALn1ilXeHZo77%2BJfE4Dq%2FDM8WF3%2FDLHOXljiZIsC1yoYOtYjkPSlRPHCjEmdXhb8p41lQ%3D)
