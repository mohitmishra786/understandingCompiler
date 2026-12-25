# The time to start five programs, in microseconds. Usage: sh times.sh
gcc -O2 starts.c -o starts
gcc -O2 empty.c -static -o static
gcc -O2 empty.c -o dynamic
awk -v n=5000 -f make.awk
gcc -O1 -fPIC -shared many.c -o libmany.so
gcc -O1 calls.c many.c -o together
gcc -O1 calls.c -L. -lmany -Wl,-rpath,"$PWD" -Wl,-z,lazy -o lazy
gcc -O1 calls.c -L. -lmany -Wl,-rpath,"$PWD" -Wl,-z,now -o now
./starts 'empty, static' ./static
./starts 'empty, C library shared' ./dynamic
./starts '5,000 functions, one file' ./together
./starts '5,000 shared, when needed' ./lazy
./starts '5,000 shared, at the start' ./now
