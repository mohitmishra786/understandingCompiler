/* The C compiler has written `tax`, and the C++ compiler looks for `_Z3taxi`. With extern "C"
 * it looks for the plain name. A C compiler does not know these words, so they are shown only
 * to C++. To rename the function in the C file to _Z3taxi would also link, and would be a
 * trap for everybody who calls it from C. */
#ifdef __cplusplus
extern "C" {
#endif

int tax(int cents);

#ifdef __cplusplus
}
#endif
