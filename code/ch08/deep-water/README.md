# Deep water, counted twice

## Question

Two functions look at 6,250,000 points of the sea and count those that are deeper
than a limit. One goes row by row and the other one column by column. Why should
the time differ?

## Hint

Write down the addresses of the first five numbers that each function reads.

## Explanation

A row lies in memory as one piece, so the first function reads neighbors. In the
second one, two numbers in a row are 10,000 bytes apart.

Memory is delivered in lines of 64 bytes. The first function uses all 16 numbers
of a line, one after the other. The second one uses one number, and when it
comes back for the next column, the line is gone from the fast memory.

GCC 16.2 can exchange the two loops at `-O3`. Look at both listings before you
rely on it.

## Answer

The same numbers arrive in the same lines, but one order loads each line once
and the other one up to 16 times.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlU01PhDAQ%2FStNT7sBEmDjR1jxpAdPHjwC2axDF5uUDmmLRgn%2F3RaI7rpG2WybFPr63sy8ZtpRzbTmKDVNso7ykiaRT8VWVu22YjShQH2qsVXgNky2NenI08PdPUlJfBGGpF%2FnUqCsSMlYs3l%2B3yh80wuwAQ3h0li4MS%2BZUxTj6g%2Bw4DU3y59aQNHW8hT5Gclz2eWS2DFEaNCeaOsqXI%2FoDhVZOLYaQPu5GYzbP89bjpwDHow8%2BOLBAc%2BNKYmXTpWpIoOC3I4FTXkVM62SE9Vi%2FZHJE29prs9%2F6p97H2f4tK0GWDdcMPXdjhSq6DK2R9iYsU9p8BiTYCcxMIqx4JWBQcU%2FGAm0KVOIrmjv%2F6FdzdWCewbxKrr%2BPfme1m1bqVCIQCA2ei9aYecnZlcTGw%3D%3D)
