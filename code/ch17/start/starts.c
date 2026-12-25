/* The time to start a program and wait for its end: the median, the shortest and the longest
 * of 201 starts, in microseconds. Usage: starts LABEL PROGRAM */
#include "../common/work.h"
#include <spawn.h>
#include <sys/wait.h>
enum { STARTS = 201 };
extern char **environ;

static double start(char *program)
{
    char *argv[] = {program, NULL};
    pid_t child;
    double before = now();
    if (posix_spawn(&child, program, NULL, NULL, argv, environ) != 0)
        exit(1);
    waitpid(child, NULL, 0);
    return (now() - before) / 1000;
}

int main(int argc, char **argv)
{
    double t[STARTS];
    if (argc < 3)
        return 1;
    for (int i = 0; i < STARTS; i++)
        t[i] = start(argv[2]);
    qsort(t, STARTS, sizeof *t, by_size);
    printf("%-28s %6.0f %6.0f %6.0f\n", argv[1], t[STARTS / 2], t[0], t[STARTS - 1]);
}
