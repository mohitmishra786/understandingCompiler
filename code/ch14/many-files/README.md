# What a build costs

## Question

A program has 202 files. How long does a build take with each kind of link-time
optimization, and how long after a change in one file?

## Hint

Which steps have to be done again if one file changes?

## Explanation

`make.awk` writes the files, and `times.sh` builds them. Without link-time optimization
a change costs one file and the link. With it, the work of the optimizer moves into the
link, and the link runs again after every change.

ThinLTO reads short summaries of all files in one step, and does the rest for each file
in parallel. So its results can be kept in a folder, and only what changed is done
again.

## Answer

See the table in section 14.4 of the book.
