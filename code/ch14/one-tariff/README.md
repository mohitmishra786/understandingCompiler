# Which price is it?

## Question

`total` gets a tariff and asks it for the price of each letter. Which function does the
call reach, and can the compiler expand it?

## Hint

Which classes can there be? Who knows all of them?

## Explanation

The address of the function comes from a table that belongs to the class, so the call
goes to an address in memory. The compiler can only replace it if it knows the class.

- `final` says that no class comes below `letter`. The call becomes a comparison.
- GCC sees only one class with a price in this file, and guesses: it compares the
  address first, and calls through the table if the guess was wrong.
- With `-flto -fwhole-program-vtables -fvisibility=hidden` Clang sees all classes of the
  program. If there is only one, the guess becomes knowledge.
- Rust writes `dyn` where a table is used. With a type parameter there is no table.

## Answer

Through a table with an unknown class, and not at all with a known one.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrNU8GK2zAQ%2FZVBC8HaOMF2aGm9m%2FTQa2EvuSUmqLbsCmzZSPKmbTb99o4seTcOpbRLDzUERdLTvDczb05Ec61FKzVJdyciCpLGIamZrHpWcZKSfD4nIdFtr3K7vekUqxoGrcz5Xmqj%2BtyAYUqUJZz2EvB7FMr0rAYhDXRK5Dyw%2FyrFGk0hRyYDa4jupuAfLkZA8a7gJetrg4gz%2Fp5Zam4MV1AKifj0ivSKbCRqH7lSouBwAsVNryRUsIE3EXyA%2BH2EUeI4uoPzyGTfmtawOnDPPcfMhD6eBdweuai%2B4JHdSLqXFxJ031wkV7YKBj1iOMTlHiQu8zl1APvZJ%2FM1mKWT74LvREZ9EK8bYbYgE5UHVxLt1foC%2FVdq0Tt523SiRpnPDiNV%2FDbBm7YzznlkoU2xRqslESweEnIOPTC3TkxW8bvforMRn0ysq3ptLr3b9Z%2FBKCYMbCfeKaW3zkzzugydVVMQq4TCYmPXsfI2gnfjp6HYzjVNV48hbRHd1Z9HH5FDW0oHcC49DS49A6%2B1tTCa1XrV4s5e0c1OtocGc655ZndC1kLyQHI0Ps2cYlTg7FJ8k4FJYYar1xuC6yAe7lBJdi3J3S4F5hPQZcO64Gl2fHppP6VLbHVAL%2Bozst1vU0%2ByGUi3%2F5hrmrll7qVmJQf%2BFSNI2JOPe2LVYLYHnJGR%2FNbPxioJQabQa%2FGdX0t5KdfMNTPEthdpqmtUkqalapuDYsdDx5QZI2M0%2Btfa%2FAC%2FSt%2BrtP16HhU6K4qmM%2FZg5yo7%2FwTEx%2Fvm)
