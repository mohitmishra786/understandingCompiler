; The product promises not to leave the range.
define i8 @promised(i8 %x) {
  %twice = mul nsw i8 %x, 2
  %half = sdiv i8 %twice, 2
  ret i8 %half
}

; This one does not promise anything.
define i8 @wraps(i8 %x) {
  %twice = mul i8 %x, 2
  %half = sdiv i8 %twice, 2
  ret i8 %half
}
