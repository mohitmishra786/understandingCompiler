/* List the sections of an object file: a small `readelf -S`. Usage: sections FILE */
#include <elf.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static char *read_file(const char *path)
{
    FILE *f = fopen(path, "rb");
    if (f == NULL)
        exit(1);
    fseek(f, 0, SEEK_END);
    size_t size = (size_t)ftell(f);
    rewind(f);
    char *file = malloc(size);
    if (fread(file, 1, size, f) != size)
        exit(1);
    fclose(f);
    return file;
}

// ANCHOR: list
static void list(const char *file)
{
    const Elf64_Ehdr *head = (const void *)file;
    const Elf64_Shdr *section = (const void *)(file + head->e_shoff);
    const char *names;
    names = file + section[head->e_shstrndx].sh_offset;
    for (int i = 0; i < head->e_shnum; i++)
        printf("%2d %-20s at %5d, %4d bytes\n", i,
               names + section[i].sh_name,
               (int)section[i].sh_offset, (int)section[i].sh_size);
}
// ANCHOR_END: list

int main(int argc, char **argv)
{
    if (argc < 2)
        return 1;
    char *file = read_file(argv[1]);
    if (memcmp(file, "\x7f" "ELF", 4) != 0)
        return 1;
    list(file);
    free(file);
}
