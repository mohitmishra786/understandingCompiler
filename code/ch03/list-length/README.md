# Following a list

## Question

The loop of `list_length` has very few instructions. Why can it still be slow?

## Hint

When does the processor know the address of the third node?

## Explanation

One round adds 1 to the length, loads `next` from offset 8, and tests it for
null. The load writes the same register that it reads: `mov rdi, [rdi+8]`.

So each load needs the result of the load before it. The processor cannot
start two of them at the same time, however many units it has. A load takes
about four or five cycles when the data is near, and hundreds when it is not.

Zig has optional pointers. `?*const Node` may be null, and the language makes
you test it before you use it. In memory it is the same address, with 0 for
null, and the loop is the same.

## Answer

The rounds form a chain of loads, and each load waits for the one before.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVkctugzAQRX9l6m7ygChk0UhQ0l1XUSpV6qpEETKGWCJjZJs2SsK%2F18ZQUnZlY83jztw5XIliSnGBioSfV8IzEgYeKVMs6rRgJCSUeESJWlIbPHKkZZ0xeFY6y1i%2BOG4STFBpWVMNKEzlmiCYj6OGr7SsWeTi%2B5YZsrM2%2BSay4lJgASVX%2BlAyLPRxQo0ZPRJME%2BwGu%2Fa2E2JYduO%2Fj7xkMEF4iGH3sd1Oex%2BtpO2ez6MhhUaL%2FqYzYjONeyTTtcROYj0maABQcarMAjlAIrQInlamJCrt6BH%2FbQW%2B4RLTYE2afeO5ztUfnBde3AN1t%2B7skTEYM8zs7i7vDmghhkAPhqjnUtZ1CC%2BzQez1MNm5ElJDjvdED2bpJOdSjVRTM7XF%2BbtKdoeHfWUgbIvofLajRuDbcTe8QegCy3dhjU77nzWPIYj%2BCfmyDNbBCDK8s5Klir2m5gw%2FFyeu%2FVymJ%2BZXwjBi0rLfNz9Uou0v)
