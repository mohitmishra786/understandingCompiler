# Two threads and one line

## Question

Two threads count bytes. Each has a tally of its own, and no byte is shared. Why
can two threads be slower than one?

## Hint

Where do the two tallies lie in memory?

## Explanation

Each tally has 32 bytes, so two of them fit into one line. A core has to own a
line before it can write to it. Both cores write all the time, and the line
travels between them.

With an alignment of 64, each tally starts a new line, and the threads do not
disturb each other.

## Answer

Because the cores share lines and not variables.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlU11vmzAU%2FStXTIoMIZSkUVaZttK0ve9l2gsg5IKTWiE2sk1D2%2BS%2Fz8aQJln3ND%2BA7Hvu17nnvnuKKsUEVx5O3z1WeXgeejXhm5ZsqIe90gs9JVpZ2ovSsi01aFLXr%2FCecTCnFnwDW8YrlS7zBG4CuF3A06umCoKbjB%2BTjGd8cBR7XtSM09G3%2BFazDScKrZY%2BXATvv4lzfxGsglK0XBd9HnSBDHRojCYDtFyZaNRgn4mEoAtdbdzvS%2FjvKBkfql4LCah%2FZPAAcWJ%2B98DNbzr1HcIePXt0rHQpy2ECt%2Fl0ahvKuGG0FLuG1VR%2BsO6Vm%2FlqYUyi0W4c3uznAmZKVw%2Fl%2FKt3zI%2BhQy4u5iNbpc9H1CpqmKww1s%2BSkqpv%2FUtaUcleKPpB16SttZ%2FbN0kbiYgdgKXfvjXt0ziFX5YVlLarZQLL3DFozWvuOEQNkVphmKSTtL3Lcx9mjzDCT9KgGnato5hRg%2F5Ny%2Fs%2B8qMhzlww5nSPbPSeMQeLJFXsjRZ7pp9dmqimHPmhKwrjauhidOsbxViVoqHooA5j%2BtOsbJDQDdoHxsEFZZpK5EdvrEGTsyr9c3d7VKQasudoJ14oHA7X5jFLZyMHNvRniLG%2F1yhOUWfl4ANR0NpOc5g%2BwDz52%2Bl4%2BXT0zzCD7fR24lqYNIbdNLaTSD4Uq219k6HJa4q21hhH0fK69j5cuu1L1Kb2bf5JDcMcLLQXuFUXF8XOqLSmg67MWpE1BdoZ1jlk3vfMO4mpkAp1GIJhAe9C4NhRE4JotVGZ7ewkxnN5dabVXu6qZiXFeC3FrpBkX%2FQzRmZ7%2BTlDiITw5Bufzgy1ZrogGnG4gcUICkw%2BY3Yan6QW3qv%2Fn2sr5%2FM4jq%2F21m5rfvwDXtCntw%3D%3D)
