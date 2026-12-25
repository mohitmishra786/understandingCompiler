# A copy for one argument

## Question

`sum_steps` may not be inlined. All its callers pass a constant for `step`. Can the
function still make use of that?

## Hint

Nobody says that a program contains each function only once.

## Explanation

At `-O3` GCC makes a copy of the function for each constant. In the copy for 1 the
loop counts with an address, and in the copy for 3 it adds 3. The parameter `step`
is gone from both. The symbols of the copies end in `.constprop` and a number.

At `-O2` GCC keeps one function that is given the step, and so does Clang 23.1.8 at
both levels.

## Answer

Yes. The compiler can write a version for each constant and send each caller to
its own.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdUUtugzAQvYrlFbQgFZDaipYz9AAhsqiZkJGcMbKHKC3K3WsCDYtEXdRejPw%2B42fPKD14j5a8LDejxFaWWSJNQ93QdCBLqWUivR2cng5KNcwOPwcGpaKILJJBgjiuyXPDqIWx1Ak%2FHJRn6H2kQ2MWSCweTslM0lInQfCNNYmwLhBbboyoxNPbDO6sE9GFwQsayrugqTxWv36xrNkb8NMGt4vfAQ%2BOZipA55pqugZsjLkbb8202NfXBE1In8U3veAI7kvxHl37v57F0jN8traHHg24dSBSd9lzHijb8zwpmX4UIt2RTdkBpEfQbB1%2Bg0g9t5XOXuQ5%2BcOb39Ppaeh5kb3eXnQVb8P%2BAT1%2FtvM%3D)
