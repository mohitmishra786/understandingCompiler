# Rules or a learned model

## Question

Can a model that was trained on many programs decide about expanding calls?

## Hint

Clang has the option `-mllvm -enable-ml-inliner=release`. Try it with the compiler of this book.

## Explanation

The option works only if a trained model was built into the compiler, and the usual builds have
none. The Clang that the Chromium project builds has two. `libraries.sh` loads that compiler and
three libraries, builds them for Arm64 with `-Oz`, once with the rules and once with a model, and
adds up the sizes of the code.

The model was trained to make programs small. It was not trained on these libraries.

## Answer

Yes. How much it helps depends on the program, and on whether it is like those of the training.
