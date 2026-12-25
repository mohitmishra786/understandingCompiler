# Who may replace this function?

## Question

In a shared library `total` calls `rate`, right above it. Why does GCC not expand the call?

## Hint

Which `rate` is used if the program brings one too?

## Explanation

On Linux a name of the program goes before the same name of a library. So a program can replace
`rate`, also for the calls inside of the library. GCC respects this and calls through the
table. Clang expands the call anyway, and then the replacement has no effect. With
`visibility("hidden")` the name does not leave the library, and both compilers may expand.

## Answer

Because somebody could replace it. Hide what is not meant for others.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlUU1Lw0AQ%2FSvDnJKa2qaCHxVP4sGTHry5Evar6UA6W3Y3hVD6390kRAXBHtw57Hy9xzzeEYMNgRwHXL8fkQyuywIbyXUra4tr1FhgcK3XfbGYwdPB%2Bk4508FOdtAGC15GW4BkM3SUJ65T5eLW%2BmF2CbOFYOI4VFmfaMsx5IKPgiE9b2PreezCDMo7WEC5XN4LPgkeodFF2QxYWUD%2FqV%2FwgV3mcDFmKp%2Fw6eq3LQVwbCFE2YVEEMhYcBtIV0JDykvfjXdWlYzRk2qjraosO1AgRQ3FLhO4JWMsC8zzHCY91cj1H1k%2FKf5UNy1%2BiZwak9bklXa7PTXWf%2FuJui6vV2nk9nE0GucvK5hvXp8fYR6iedDlDZ6KaVv37q%2BuytuzkI8Un%2BG8vjs%3D)
