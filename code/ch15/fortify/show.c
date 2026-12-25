void badge(const char *name);

int main(int argc, char **argv)
{
    badge(argc > 1 ? argv[1] : "ada");
}
