# One processor is the goal, and all must work

## Question

`-march` chooses the instructions that may be used. What is left for `-mtune`?

## Hint

Adding one can be written with `add` and with `inc`.

## Explanation

`-mtune=znver5` uses nothing that an older processor lacks. It chooses among instructions
that all of them have. `inc` is one byte shorter than `add` with a 1, and it does not write
the carry flag. This was a reason to avoid it on some old processors.

## Answer

The choice among equal ways, and the order of the instructions.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9TssKwkAM%2FJWQk9ZqqaBCpXj15ge4Hsoa6kKbyD4qWvrvbimiJzMQkswMmR4dOWeEHRbnHs0VizzFpuI6VDVhgRpTdBKsHpcsgRMTtGIJOuOMF7uCozygrfgJVbz6G8XO8jhAkik27D%2FC2TgnWgL7ueJeMcSy5INlWCwmYq94UBw%2FamnvpiH7TYW6zrfrSMndT3FxeVrD0vlrqfMdDul%2FXesDU%2Fnijuzmx3WJeAOTSVRO)
