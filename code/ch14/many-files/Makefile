# CC, F (flags for everything) and L (flags for the linker) come from outside.
SRC := $(wildcard *.c)
prog: $(SRC:.c=.o)
	$(CC) $(F) $(L) $^ -o $@
%.o: %.c
	$(CC) $(F) -c $< -o $@
