/** The program has one kind of tariff for a long time. Then a second class is loaded. */
class Shop {
    // ANCHOR: tariff
    abstract static class Tariff {
        abstract int price(int cents);
    }

    static class Plain extends Tariff {
        int price(int cents) {
            return cents;
        }
    }

    static int total(Tariff t, int[] cents) {
        int sum = 0;
        for (int c : cents)
            sum += t.price(c);
        return sum;
    }
    // ANCHOR_END: tariff

    static class Reduced extends Tariff {
        int price(int cents) {
            return cents / 2;
        }
    }

    /** Many calls, with pauses in which the compilers can finish their work. */
    static void run(Tariff t) throws InterruptedException {
        int[] cents = new int[1000];
        long sum = 0;
        for (int i = 0; i < 100_000; i++) {
            cents[i % 1000] = i % 900;
            sum += total(t, cents);
            if (i % 10_000 == 0)
                Thread.sleep(20);
        }
        System.out.println(t.getClass().getName() + ": " + sum);
    }

    // ANCHOR: load
    public static void main(String[] args) throws Exception {
        run(new Plain());
        System.out.println("now the second class is loaded");
        Class<?> second = Class.forName("Shop$Reduced");
        run((Tariff) second.getDeclaredConstructor().newInstance());
    }
    // ANCHOR_END: load
}
