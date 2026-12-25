/* On how many days was there more rain than the day before? */
int wetter(const int *mm, int days)
{
    int count = 0;
    for (int i = 1; i < days; i++)
        count += mm[i] > mm[i - 1];
    return count;
}
