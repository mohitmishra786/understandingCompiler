/* Write the machine code of a recipe into memory. */
#define _DEFAULT_SOURCE
#include "recipe.h"
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>

#ifdef __x86_64__
// ANCHOR: x86
static unsigned char *put(unsigned char *to, const char *bytes, int n)
{
    memcpy(to, bytes, (size_t)n);
    return to + n;
}

/* The bytes of one step for x86-64. x is in rax. */
static unsigned char *step(unsigned char *to, struct step s)
{
    if (s.op == '+')
        to = put(to, "\x48\x05", 2); /* add rax, number */
    else if (s.op == '-')
        to = put(to, "\x48\x2d", 2); /* sub rax, number */
    else
        to = put(to, "\x48\x69\xc0", 3); /* imul rax, rax, number */
    return put(to, (const char *)&s.number, 4);
}

int translate(const struct step *s, int steps, unsigned char *code)
{
    unsigned char *to = put(code, "\x48\x89\xf8", 3); /* mov rax, rdi */
    for (int i = 0; i < steps; i++)
        to = step(to, s[i]);
    return (int)(put(to, "\xc3", 1) - code); /* ret */
}
// ANCHOR_END: x86
#else
/* The words of one step for Arm64. x is in x0, and the number goes into x1. */
int translate(const struct step *s, int steps, unsigned char *code)
{
    uint32_t *to = (uint32_t *)(void *)code;
    for (int i = 0; i < steps; i++) {
        uint32_t number = (uint32_t)s[i].number;
        *to++ = 0xd2800001 | (number & 0xffff) << 5; /* mov x1, the low half */
        *to++ = 0xf2a00001 | (number >> 16) << 5;    /* movk x1, the high half */
        *to++ = s[i].op == '+' ? 0x8b010000 : s[i].op == '-' ? 0xcb010000 : 0x9b017c00;
    }
    *to++ = 0xd65f03c0; /* ret */
    return (int)((unsigned char *)to - code);
}
#endif

// ANCHOR: allow
unsigned char *room(void)
{
    return mmap(NULL, ROOM, PROT_READ | PROT_WRITE,
                MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
}

/* From now on the memory can be executed, and not written. */
recipe *allow(unsigned char *code, int bytes)
{
    mprotect(code, ROOM, PROT_READ | PROT_EXEC);
    __builtin___clear_cache((char *)code, (char *)code + bytes);
    recipe *f;
    memcpy(&f, &code, sizeof f);
    return f;
}
// ANCHOR_END: allow
