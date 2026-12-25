# The path that nobody takes

## Question

The error path is almost never used. Where should its instructions be?

## Hint

What does the processor load after an instruction that is not a jump?

## Explanation

Instructions are loaded in the order of their addresses. A jump that is not taken
costs less than one that is, and instructions that are never used waste room in
the cache. So the usual path should run straight on, and the rare one belongs
somewhere else.

In `number` the rare path is a single jump to `refuse`. There is nothing to move,
and no hint changes the code.

In `clean` the rare path calls a function and then goes back into the loop.
Without a hint both compilers already arrange the loop so that a good reading
takes one jump. `clean_wrong` has the hint the wrong way around. Now the call
stands in the middle, and every good reading takes a second jump over it.
`bench.c` measures what that costs. It depends on the processor.

`clean_likely` gives the same wrong hint with the C++ attribute `[[likely]]`. GCC 16.2
and Clang 23.1.8 both follow it. `#[cold]` marks a function in Rust that is
hardly ever called.

## Answer

Behind the loop, out of the way of the usual path.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNq9Vk1v2zAM%2FSucCjR2vmqnRdc5bS877TRg19gwFFlJhCmyIclNuy7%2FfbRl56tLiqLdfIgSkqKpx6fHPBPDjRG5MiSaPBORkSjsE0nVvKRzTiLCSJ%2BYvNSs%2BnEmFJNlxuHW2EyK6XBxH6uLLvzgRa6tAQpsQTVllmuwC2pBGFC5RXsm5sL2gaoMNLelVgYG4RC%2BKTTldoHxMyH5ELoXsZK5mmPUrDTcY1iZrbNC1%2FJH648bvyqXU65f86cLoexfg15JE6vnWAE%2BddQDlSWHOwjGzjjLNXhjFzqG6rPX86HZUT1iBl7thVvoBB34%2FdsFwz10vnT8bWD1OEDaE7cFtt723W7tQhhAr00%2BqJK3wWu3NNnqcPSsD456BJEPOG%2BaTkshrVApfyw4sycA6EPg%2F2cQkMYsXxZIMr2lOmHz8HqErryw7g6QwfcRDJDddyz8TNbJuu8iR8cvheO%2FpIxXF0BzmgmEcMplvoLgBcXdHUDgM%2FkE%2FAGtjErJM0d97A1mKKjQnvtaJ3N8fchFBkxyqmpf97HvmqW2zav7VBtF3T1cbkHhgu3ab9bjRCToCw66UJvv2hKqX37Loe3rU001%2F4AaXhCmLaqmByCuKw7OBTFReUxqjN5e70pjOf%2B24LApuHpTH8RG%2BWLyxM1bCn8nTy%2F3edrr7TIVbwvHWxGTr1jRKartBe4AKcVPLp8%2Bkn4wmbikSbLBD6jBzkv5XtBOYNbrjQLSYkZYBdnoMrw5Gb3B%2BGoPY10auzcjJyyXWRKrmXLH8aiNoDTiF%2FdhcA%2Fi%2BqpVzkGI4oVTEs%2BL1oa3RTkF3NoMpkrhIjiflDfJ4W7JLSxLuxVr9O3qNcV5e858bHSt2EOBPfX8IcfMXFPLvUMF%2F8SGwqTUMCHSel7vR%2BzoanuuXYleH1Hr4UrTokBqpctSemHgbw00yzwsOopmOl96DMGYVlJ%2BoOV1lgacs4nK0yWCL3nioCqVobNKJnYYu4Ev1aZBsOsmXnnTB3WkGw3i2PEoMlIw7upCtVulBcW%2FN3Uq3F%2BNrqOk02EYBMEBkSryJOs%2FmdLmWQ%3D%3D)
