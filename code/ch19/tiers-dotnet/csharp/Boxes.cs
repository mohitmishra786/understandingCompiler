// How many boxes can be filled with n eggs? The size of a box is known when the program starts,
// and not before.
using System;
using System.Diagnostics;
using System.Runtime.CompilerServices;
using System.Threading;

static class Boxes
{
    static readonly int PerBox = int.Parse(Environment.GetCommandLineArgs()[1]);

    // ANCHOR: full
    [MethodImpl(MethodImplOptions.NoInlining)]
    static int Full(int eggs)
    {
        return eggs / PerBox;
    }
    // ANCHOR_END: full

    // Returns the nanoseconds for one call, in a block of calls.
    static double Block(int calls)
    {
        long start = Stopwatch.GetTimestamp();
        int sum = 0;
        for (int i = 0; i < calls; i++)
            sum += Full(i);
        long end = Stopwatch.GetTimestamp();
        if (sum == 1)
            Console.WriteLine();
        return (end - start) * 1e9 / Stopwatch.Frequency / calls;
    }

    static void Main()
    {
        double all = 0;
        for (int calls = 10; calls <= 100_000_000; calls *= 10)
        {
            all = Block(calls);
            Console.WriteLine($"{calls,11:N0} calls {all,8:F2} ns each");
            Thread.Sleep(200);
        }
    }
}
