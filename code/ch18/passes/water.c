#define LIMIT 10

/* How much water does a plant need? */
int water(int wet)
{
    int dry = LIMIT - wet;
    if (dry < 0)
        dry = 0;
    return dry * 2;
}
