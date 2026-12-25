#include <atomic>
#include <mutex>

struct table { int square[100]; };
static std::atomic<int> times_built;

static table *build()
{
    table *t = new table;
    for (int i = 0; i < 100; i++)
        t->square[i] = i * i;
    times_built++;
    return t;
}

// ANCHOR: checked
static std::atomic<table *> ready;
static std::mutex door;

static table *get_table()
{
    table *t = ready.load(std::memory_order_acquire);
    if (t == nullptr) {
        std::lock_guard<std::mutex> inside(door);
        t = ready.load(std::memory_order_relaxed); // look again
        if (t == nullptr)
            ready.store(t = build(), std::memory_order_release);
    }
    return t;
}
// ANCHOR_END: checked

// ANCHOR: easy
static table *easy_table()
{
    static table *const t = build();
    return t;
}
// ANCHOR_END: easy

extern "C" int square(int i) { return get_table()->square[i]; }
extern "C" int easy_square(int i) { return easy_table()->square[i]; }
extern "C" int tables_built() { return times_built; }
