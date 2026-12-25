# A profile from start to finish

## Question

`field_length` compares each character with a quote, a backslash, a comma and the end of
the line. Which question comes first?

## Hint

Count how often each part runs. `count.c` does it by hand.

## Explanation

`-fprofile-generate` puts such counters into the program. A run with training data
writes them into a file. `-fprofile-use` gives the file to the compiler, which puts the
frequent blocks one behind the other and moves the rare ones away.

`times.sh` compares three builds: without a profile, with the right one, and with the
profile of a file that looks different.

## Answer

The one that most characters fail, and only a run can tell which that is.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlk%2BFu2jAUhV%2Fl4EolgQAJnboKFKRpD7Af2z%2BCaOo4YClxWOxo7SjvvuuElABVVWlXSMn1vedcx%2F7YMy20loXSbLbcM5mwWeCxLFabKt4INmOceUwXVcltkhVqg1SKLFlnQm3M1uGkNODbuMTAiGfjziMVqckAv7YCTQ%2BKFIayVJbUWqvH%2BAZe5HkMoRINaTyIZy52BlLhd1UYoccYTCL1iYGR2kcKFHWvRAh%2F3iykRQlHKtM4JnVlDjkcujhKbNRWnIrWbSlX81NJpnCoEqIfsb57Wrfx5tlr3joykWnR1VL0cXt7HIAhgtWFGe3pPf3RwKvVxzkuXl%2FRGqt%2BN%2FMv91gKU5UK8uh9iBT96D7p6HcyE%2BXpzhnfBPdTKhU708DARj%2BmGGmThDz4yg5e28ctG9O74OGD5lXbPj1Dqay06dI0mUz%2BHxOCjWxu8DNOhXlpskd70o%2FIaZ5V4o8k%2Bxh%2FRVng6cUIEt0sVbHOaW%2BZWEVqVz2hUposaIARdGYR%2Bx4xpOoMvnWpHWs9w6DBsHpwMVpA3n9picqEgZNXtEMP9tFeWgjH95DGdLXuvOW12HVBzGPDtw3U4zhJHHmGqY0nyyHCxRV83lVfzRwx1LGz4Lno0b%2FAWlAaIrgSerWq1w5YvDGEWNvvfGeShbDx%2FLh3bVv2h9Ni57XZzSc4LYPA9%2F0L9ixxq8M%2Fw4BlfQ%3D%3D)
