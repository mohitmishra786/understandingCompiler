# Eight lanes in three languages

## Question

Intrinsics tie a program to one kind of processor. Is there another way to say "do
eight at once"?

## Hint

Say what you want, and let the compiler find the instructions.

## Explanation

GCC and Clang have vector types for C and C++, Zig 0.17.1 has `@Vector`, and in Rust
1.100.1 an array of eight numbers with a loop over it is enough. All of them become
two registers with SSE2, one with AVX2 and two on Arm64.

All three keep eight sums and add them at the end. That is another order than in a
plain loop, so the result can be rounded differently. Here the programmer has
decided that, and not the compiler.

## Answer

Vector types, or arrays with a fixed length.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9VNtuozAQ%2FZURK1WQACJJlUUkqbqqtK8r7cO%2BJAgZMIkVMMg2bS7Kv%2B8YSANRG16M52LPnHM8Z0NSKVnJpRGszwZLjWBiGznh25psqREYyXhs2IYsa5Ho7Q%2FGk7xOKSwTqQTj25cN33B1rGhKM8jykiigbLtTEEVEYURcKxpFpvlOE1WKSLITNWdTy7IWOpEeFBUcNsbbxuiy01JFSVWZCdakOtuI2DDYxzbkJd8Ctzb8vOGAX3urrAsJKzhfFq01KwWYTShDs7fAZQw%2BLFfAm%2F8V%2BBZ0J9xOOdhwXNyMUqVBUNAiqY7mE%2FoInsFs0L2UGRys70KPNsSD0OMgVJeKBRxg9Hnbpau66VKViuRN1b1eGFewb1vZwxJ8XMZj63Zqm4TH6uPX%2B7DLFVTVCHTjRRPeg6wmZVGxnIob98Z2Mp%2Bip6xUqwnD%2BTMFpyAi2a0O%2FtyZPzvvM3CwzRUqY%2BoZl%2FBit7nTgW5ELVVfOFUdQ8Y1uyYJ4GmdzaYhwnP9tcB5Afy5cpFTBSayHlnYK3GJjJJdzfcyCJb%2Bi3mFsYmKu6j4UVRRf2pj7bke3rQAP%2BwDqzm3gHG8jaEoTcs9scqMB%2BrQgXsd47mu33dc%2BUTAG0r1iqze8O%2BR2y06%2FHoT%2FptWw8qG%2F1jzMioQyJyGG65hq7kkGYXhW2mgjITUaI66tzGbNoj2tzyAWovvHt9a0larMmcJDYJMlEUkyEdUEaFkV7Qma%2BjQlHDLhjtrrK3WA1mJycTzvDthgfMGiogtVU5S1Td59TQ1G2jqxLZ9SdFDVQp1hQKdGov1KByiMTTc8OiB8U5EQ0cAr%2F%2BaMWX6tvZrVb3KKifK9K5i0rGsO6T3Nj922DG%2Bzs%2FpYkHQbO8HTFvL4auryJq5brjW2grd0eI%2B5%2FhVTvxdzoPp0s2CV0HTOqGm%2BytN7SbeejQZTt7k5%2BSewb80p0TS3wTrc7KyYMrJBCmoU5U4qKjA0dFRG82fo5ba8PIfgN3uNQ%3D%3D)
