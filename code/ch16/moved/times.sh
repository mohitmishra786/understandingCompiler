# One program, unchanged. Its environment has a variable NAME that it never reads, and
# we make it longer. Usage: sh times.sh [OPTION ...], options for louder.c
gcc -O3 "$@" -c louder.c && gcc -O2 main.c louder.o -o louder
for length in 0 16 32 48 64 80 96 112; do
    printf 'NAME has %3d letters: ' $length
    env -i NAME="$(printf "%${length}s" '' | tr ' ' x)" setarch -R ./louder
done
