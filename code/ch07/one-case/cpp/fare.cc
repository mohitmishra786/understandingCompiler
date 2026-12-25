// ANCHOR: fare
struct Bus { int fare(int) const { return 3; } };
struct Train { int fare(int km) const { return 2 + km / 10; } };
struct Taxi { int fare(int km) const { return 4 + 2 * km; } };

template <class Vehicle>
int both_ways(Vehicle v, int km)
{
    return v.fare(km) + v.fare(km);
}

extern "C" int taxi_cpp(int km) { return both_ways(Taxi{}, km); }
// ANCHOR_END: fare
extern "C" int train_cpp(int km) { return both_ways(Train{}, km); }
extern "C" int bus_cpp(int km) { return both_ways(Bus{}, km); }
