# What is in the slot of `tax` before and after the first call? Usage: sh slot.sh PROGRAM
slot=0x$(objdump -R "$1" | awk '$3 ~ /^tax/ { print $1 }')
gdb -q -batch -ex 'b price' -ex run -ex "info symbol *(long *)$slot" \
    -ex continue -ex "info symbol *(long *)$slot" "$1" 2>&1 | grep ' in section '
