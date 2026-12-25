# Ten parts of four

## Question

An order has room for 4 parts. What happens if somebody asks for 10?

## Hint

How many rounds can the loop make before it leaves the array?

## Explanation

Reading `part[4]` is undefined, so the loop cannot run more than four rounds. GCC
16.2 draws two conclusions. At `-O3` it writes the four rounds one after the other
and does not even ask whether `n` is greater than 4. In `used` the test
`n > 4` comes after the loop. If the loop has ended, `n` was at most 4, so GCC
removes the test at `-O2`.

`used_checked` asks before the loop. Rust compares `n` with the length and stops the
program.

If the array is the last field of the struct, GCC is more careful, because many old
programs use such a field for arrays of any length.

## Answer

GCC adds four and forgets the check. The check has to come first.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq9U9tq4zAQ%2FZVBhcVObDdOwy44TfahL33rB8QmuLLiFeuMgi5s25B%2F78iX1Cm0tC9rsIVGZ2bOGR0fmRHGSIWGZZsjkxXL0og1JdaurAXLGGcRM8pp7jfGasctKF0JDcccgR6JFg6ltptFsRxHZEXbE705%2BoBVtmwCTo0sXJSZqKjNwDDHUUnj9rCCWV9ypzQEPizbIC23gLRMp2EH8I9Pma5AxeuWjxz4aGGdRn%2FsGXlC1xO4V%2F9gX%2BJzy91AqQW1BWfEb4hTkDtAkIZYK2hKXYsEJtedEIJU39DBlaPvN5V0SRdaYH0u0etBCi2gpZt1GYO8geaW%2FxH879fp7iBoi46Y9L3idPk%2FJI1UkO242h9kI%2FSbNRmv059zOlIH23mWxQ83EBtbrXj6i52iT3DzEa4YkPMLs2tn7NjvB%2FcIO%2By961ln8GMjb%2BZLWBQRYEZTli8ihHgNFB3%2BiFZekmCRSCt0ECbkvCDs7%2BZqg2pLxqsbUeToG4gnQiHk7C5n525bbb7e8I1f1N7nh%2BPTaTqbzd7NxU%2BjOL0CK%2FA%2BJQ%3D%3D)
