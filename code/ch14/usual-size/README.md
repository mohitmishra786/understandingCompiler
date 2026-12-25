# The usual number

## Question

The divisor is 12 in 99 of 100 calls. How can a division profit from that?

## Hint

A division by a constant needs no division. Section 4.7 shows how.

## Explanation

GCC's profile also counts values. The build with the profile asks first whether the
divisor is 12. If so, a multiplication does the work. If not, there is still `idiv`.

Clang 23.1.8 does not do this for divisions.

## Answer

Ask for the usual number first.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kNFqwjAUhl%2FlcGCwlUhphTkqslvvfIBVJEuPNRBPSpKio%2FjuS41huzK5OT%2FfdwJ%2FJvTkvbbssfmaUHfYVAKN5H6UPWGDCgV6Ozo1h7KArb3AWfIPHEdj4NteyYN0BOFEjgRI7uCUlUGTemBDx%2FAJRdmy5pDWXucpKQLuM7lDJCkU88Zby1PLEM89wiY%2F%2BZLldcKOwug40%2FIfvbUcGyh7HrQh99cSVV%2B91xHZIaT6uNjVsPCh26hqhTeRPTX%2FRr2sPp7I%2B3h%2FAUvCa%2Bo%3D)
