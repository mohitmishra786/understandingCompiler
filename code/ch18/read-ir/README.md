# Reading LLVM IR

## Question

How does a compiler hold a function while it works on it?

## Hint

Look for the variables. After the first pass they are gone.

## Explanation

At the beginning each variable has a place in memory, and each use is a load. `mem2reg`
removes the places. From then on each name has one value, and where two ways meet, a `phi`
chooses. `common/ir.sh` removes the notes that are not needed for reading.

## Answer

As a list of blocks, whose lines each define one new name.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNpFT01rwzAM%2FStCu7Shpkl62EhXdl1ho4f1Vu8QbLU1JHKwnZUS%2Bt9nJ4FKF70PHnoDevLeWPZYnQY0GqtihU3Nl76%2BEFaocIXe9k4l8KLpbJjga%2F%2B9P0KRS5a8zuDT3qDt1RVudSAH2pKHGrqYEoCJ9Adka8kmotGwGC8KS8mDZIiTCO3usJuTRZK3s3aGRdLeIV9OTJrJnc8eR6F3PJIZlJF8SI5%2FK9t2piH37IZKpW7lpniLuu3C1BzFoQTxA4JaE0TT%2FLUgfNA7Vbzi4zfuP3ZiW0c%3D)
