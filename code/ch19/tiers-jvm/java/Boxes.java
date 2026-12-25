/** How many boxes can be filled with n eggs? The size of a box is known when the program starts. */
class Boxes {
    static final int PER_BOX = Integer.getInteger("box");

    // ANCHOR: full
    static int full(int eggs) {
        return eggs / PER_BOX;
    }
    // ANCHOR_END: full

    static double block(int calls) {
        long start = System.nanoTime();
        int sum = 0;
        for (int i = 0; i < calls; i++)
            sum += full(i);
        long end = System.nanoTime();
        if (sum == 1)
            System.out.println();
        return (double) (end - start) / calls;
    }

    /** The table goes to standard error, so that the messages of the JVM stay apart. */
    public static void main(String[] args) throws InterruptedException {
        for (int calls = 10; calls <= 100_000_000; calls *= 10) {
            System.err.printf("%,11d calls %8.2f ns each%n", calls, block(calls));
            Thread.sleep(200);
        }
    }
}
