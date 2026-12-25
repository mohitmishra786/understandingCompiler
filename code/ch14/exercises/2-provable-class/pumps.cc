/* Exercise 2: water_of gets a garden pump, and it still asks every time which
 * pump it is. Nobody has derived a class from garden_pump, and nobody shall.
 * Tell the compiler. Keep the virtual functions: other files need them. */
struct pump {
    virtual int liters(int minutes) const = 0;
    virtual ~pump() = default;
};

struct garden_pump : pump {
    int liters(int minutes) const override { return minutes * 35; }
};

static int water_of(const garden_pump &p, const int *minutes, int n)
{
    int sum = 0;
    for (int i = 0; i < n; i++)
        sum += p.liters(minutes[i]);
    return sum;
}

extern "C" int water(const void *garden, const int *minutes, int n)
{
    return water_of(*static_cast<const garden_pump *>(garden), minutes, n);
}

extern "C" const void *new_garden_pump() { return new garden_pump; }
