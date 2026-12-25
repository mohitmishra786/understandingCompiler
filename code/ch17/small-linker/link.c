/* A linker for object files that contain only code. It puts the code of all files into
 * memory, fills the gaps, and calls `price`. Usage: link NUMBER FILE.o ... */
#define _GNU_SOURCE
#include <elf.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
enum { MOST = 16, ROOM = 1 << 20 };

// ANCHOR: object
struct object {
    char *file;
    Elf64_Shdr *section;    /* the table of sections */
    int sections, code;     /* how many, and which is .text */
    Elf64_Sym *symbol;      /* the symbol table */
    int symbols;
    const char *names;      /* the names of the symbols */
    unsigned char *address; /* where the code lies now */
};
// ANCHOR_END: object
static struct object object[MOST];
static int objects;

static char *read_file(const char *path)
{
    static char room[ROOM];
    FILE *f = fopen(path, "rb");
    size_t size = f ? fread(room, 1, sizeof room, f) : 0;
    if (size == 0)
        exit(1);
    fclose(f);
    return memcpy(malloc(size), room, size);
}

static void load(struct object *o, const char *path)
{
    o->file = read_file(path);
    Elf64_Ehdr *head = (void *)o->file;
    o->section = (void *)(o->file + head->e_shoff);
    o->sections = head->e_shnum;
    const char *titles = o->file + o->section[head->e_shstrndx].sh_offset;
    for (int i = 0; i < o->sections; i++) {
        Elf64_Shdr *s = &o->section[i];
        if (strcmp(titles + s->sh_name, ".text") == 0)
            o->code = i;
        if (s->sh_type == SHT_SYMTAB) {
            o->symbol = (void *)(o->file + s->sh_offset);
            o->symbols = (int)(s->sh_size / sizeof(Elf64_Sym));
            o->names = o->file + o->section[s->sh_link].sh_offset;
        }
    }
}

// ANCHOR: find
/* Step 2: the address of a name, from whichever file defines it. */
static unsigned char *find(const char *name)
{
    for (struct object *o = object; o < object + objects; o++)
        for (int i = 0; i < o->symbols; i++) {
            Elf64_Sym *s = &o->symbol[i];
            if (s->st_shndx == o->code
                && strcmp(o->names + s->st_name, name) == 0)
                return o->address + s->st_value;
        }
    fprintf(stderr, "undefined reference to `%s'\n", name);
    exit(1);
}
// ANCHOR_END: find

// ANCHOR: patch
/* Step 3: fill one gap. */
static void patch(unsigned char *gap, unsigned char *target,
                  long type, long addend)
{
    int64_t distance = target + addend - gap;
    uint32_t word;
    memcpy(&word, gap, 4);
    if (type == R_X86_64_PLT32 || type == R_X86_64_PC32)
        word = (uint32_t)distance;
    else if (type == R_AARCH64_CALL26 || type == R_AARCH64_JUMP26)
        word = (word & 0xfc000000) | (distance / 4 & 0x03ffffff);
    else
        exit(2);
    memcpy(gap, &word, 4);
}
// ANCHOR_END: patch

static void fill_gaps(struct object *o)
{
    for (int i = 0; i < o->sections; i++) {
        Elf64_Shdr *s = &o->section[i];
        if (s->sh_type != SHT_RELA || (int)s->sh_info != o->code)
            continue;
        Elf64_Rela *r = (void *)(o->file + s->sh_offset);
        for (size_t k = 0; k < s->sh_size / sizeof *r; k++) {
            const char *name = o->names + o->symbol[ELF64_R_SYM(r[k].r_info)].st_name;
            patch(o->address + r[k].r_offset, find(name), (long)ELF64_R_TYPE(r[k].r_info), r[k].r_addend);
        }
    }
}

// ANCHOR: main
/* Step 1: read the files, and put their code one behind the other. */
static unsigned char *place(char **path, int n, unsigned char *next)
{
    for (objects = 0; objects < n && objects < MOST; objects++) {
        struct object *o = &object[objects];
        load(o, path[objects]);
        Elf64_Shdr *code = &o->section[o->code];
        o->address = next;
        memcpy(next, o->file + code->sh_offset, code->sh_size);
        next += (code->sh_size + 15) / 16 * 16;
    }
    return next;
}

int main(int argc, char **argv)
{
    unsigned char *memory = mmap(NULL, ROOM, PROT_READ | PROT_WRITE,
                                 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    unsigned char *end = place(argv + 2, argc - 2, memory);
    for (int i = 0; i < objects; i++)
        fill_gaps(&object[i]); /* steps 2 and 3 */
    mprotect(memory, ROOM, PROT_READ | PROT_EXEC);
    __builtin___clear_cache((char *)memory, (char *)end);
    int (*price)(int);
    *(void **)&price = find("price");
    printf("price(%s) = %d\n", argv[1], price(atoi(argv[1])));
}
// ANCHOR_END: main
