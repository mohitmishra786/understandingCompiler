using System;
using System.Threading.Tasks;

// ANCHOR: port
/// A place where the outside world puts a number.
class Port
{
    TaskCompletionSource<int> next = new();

    public Task<int> Read() => next.Task;

    public void Put(int value)
    {
        var full = next;
        next = new();
        full.SetResult(value);
    }
}
// ANCHOR_END: port

static class Program
{
    // ANCHOR: area
    public static async Task<int> Area(Port port)
    {
        int width = await port.Read();
        int height = await port.Read();
        return width * height;
    }
    // ANCHOR_END: area

    static void Main()
    {
        for (int i = 0; i < 1000; i++)
        {
            var port = new Port();
            Task<int> task = Area(port);
            bool early = task.IsCompleted;
            port.Put(i);
            early |= task.IsCompleted;
            port.Put(7);
            if (early || task.Result != 7 * i)
                throw new Exception($"wrong result for {i}");
        }
        Console.WriteLine("ok");
    }
}
