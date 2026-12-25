# Instructions that not every processor has

## Question

What does a compiler do with permission to use newer instructions?

## Hint

`flags & ~off` and counting ones take one instruction each on newer processors.

## Explanation

x86-64 has four agreed levels. The first is what every such processor can do. `x86-64-v2`
adds `popcnt` and more, `x86-64-v3` adds AVX2, `andn` and `vfmadd`, and `x86-64-v4` adds
AVX-512. Without a flag, GCC and Clang take the first.

Each language has its own spelling: `-march=x86-64-v3` for GCC and Clang, `-C
target-cpu=x86-64-v3` for rustc, `GOAMD64=v3` for Go, `-mcpu=x86_64_v3` for Zig. Go is
different in one point: for the first level it asks the processor while the program runs.

## Answer

It takes shorter ways: one `popcnt` for a dozen instructions, and eight lanes for four.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdVV1v0zAU%2FSsXI6F0Tbok7QrK6ECqxGsR4m3pQuo6qTXHjmKHTRvjt3MdpzQZAgF5qJ374XvPucfpI9FMa66kJsn1I%2BF7kkQ%2BEbks27xkJCGU%2BESrtqH25fwMPh8Y7Lk2uaQMVAG5EIDhTCe41BoMr5gGwWRpDj7kcg8GM0SuDdScUTaDs%2FNUFkLlBvQdrzyKtQ04w5k9woeRqWHa%2BMClcWUmqXxMJeDj%2FJXC0BWEl71RNeDZYN4ZcXnr8nA7nU6gzz3l7zHOVr3mWziDi3AWFjAFWxQtl6fovs4ertz2HW6TbtsHPbmlYaZt5NGBxlQia2vB8qZjohB5qeGLKoovjh6qWmz37oC9cEtcYRxFHWJ8y5T0Wql5KdkehJKlO8KHsREPPFHTN5Flu5YLw2VWq7qrIzxX%2FxV8twmuQ5wwVVXNBWtOKiC0jJYxulRtnDxIsJlDUOUNPazu3yyD5SL4igZt9isavSZP%2FjGRWvnE8%2BjNv2Rvj%2FnxWH7T6VCAL7mkot0zeLvj5sqSy%2B4NQ6gpWacEBpxltK7%2FlzdsKkmOlP09Y78S1qGbTuMQgk38HH08AD0fgW5abUaor6XKKvQLtk1l3e5ghLqQP0E32rWbQLtc%2BBZct5tAcAXtPD7K%2FyemFxbTrMOJ6Ux7kz%2Fga6IoDMNnQ4VgDSZvSmYCWren0Q7ALUbgSjWEVuf0Fu1Q5VzacfKqVo0BD%2FcmJUWFP25b5eZwjkPX1jDprtV5qRKpuBRcMvyktJJ2PGyk108awUGLmrAEWGk82qP6GdujZhuEvLbgl4sjJTe9Irqb251pW%2FMmLpkXxxLhLsLHh3AXRmE0gRcriOHbt6P7xtX1wokPzrucuyNSU%2BeSUy8ld40VYEd%2BSiwkY4saBD372GC6kBikbjvf70Unong5HsqA%2BosR9Q%2B8HHLP7juuB%2FLBgN%2Foh2Y9gYNr8h6vyPrfrshDGL2OnivoE8Ovo2Yf7H9EUPUqypaLzKlo%2B%2FQDx1Mokg%3D%3D)
