# Fields that are read often

## Question

A loop looks at 4 bytes of each customer. A customer has 128 bytes. What does
the loop pay for?

## Hint

Count the lines that arrive for 1000 customers.

## Explanation

Each customer fills two lines, and the loop needs one of them for 4 bytes. If
the two fields that are read often lie in an array of their own, eight customers
share a line.

With 100 customers everything fits into the closest memory, and the layout does
not matter.

## Answer

For all lines that it touches. Splitting the struct makes 1000 lines into 125.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrFU9tOwzAM%2FRUrTxtr0ToQTIPyC3xAN02Vk3WRUrvKhQem%2FTvpZdo0ihDwQKs28uUc%2B1jxQTjlnGZyYlUchJZilSXClFSFslJiJVAkwnGw2BrO24AeMDjPtbJwWBPER5MHLZ%2FORsPx7wYH7ksLVNaquJ9vLn2llDYWL5ad%2Bxi%2FNV1V2O7Zf19lHIps5An7gx4MUwXIgfzWatxPMM7Gw7XyG0ygy6Sk68XoWvvpZ%2FjWNUb7cZJO3JdEf%2BtkTYPyLrSLJBJymA%2FSd2xh0kV0543HM1A8ZrNpn9FntahZDljozW0%2FbXjJ%2BwoDk1U%2BWOpT2wGO9P3LEfyfgnjjketGG2XPWyGwyh4WMcSN79dFpK8LSHfEqbdKpW8KPVv9riB1XuaYPYpjcsJiu1GLu2w5TnCBbc1Alo1JDXPjLtg28f0Ayqo7rQ%3D%3D)
