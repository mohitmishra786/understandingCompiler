# Without debug information the debugger knows no variables. It still knows
# the registers. The calling convention says that the first argument is in rdi
# when the function starts, and the breakpoint stops there.
#
# Common wrong answer: print $edi. It works for these small numbers. For a
# long it shows only the lower half.
break check_code
run
print $rdi
continue
