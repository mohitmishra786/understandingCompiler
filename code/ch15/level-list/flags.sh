# The options that a level of GCC switches on. Usage: sh flags.sh 2
gcc -Q --help=optimizers -O$1 | awk '$2 == "[enabled]" { print $1 }'
