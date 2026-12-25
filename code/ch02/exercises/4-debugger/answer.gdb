# Exercise 4: vault.c is compiled with -O2 and without debug information, and
# it calls check_code with a secret number. Write the commands that stop there
# and print the number in decimal. This attempt asks for a variable.
break check_code
run
print code
continue
