# When the fields belong together

## Question

The energy of a body needs its mass and three speeds. Is it better to keep each
field in an array of its own?

## Hint

Count the lines for one body in both layouts, when the bodies are visited in
random order.

## Explanation

If all fields are in one struct of 32 bytes, one line brings everything. With
separate arrays each field is in another place, so one body needs four lines.
These four loads do not wait for each other, though. Many processors run them at
the same time, and then the difference is small.

If the bodies are visited in order, both layouts use every byte of every line,
apart from the fields that nobody reads.

Zig 0.17.1 has the layout with separate arrays in its standard library, as
`MultiArrayList`.

## Answer

Keep together what is read together. For random visits that is the whole record.
How much it matters depends on the processor: we measured everything from no
difference to a factor of 3.7.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtVN1vmzAQ%2F1dOPExACG2o1ErpMm172NOmSdtjQJUBN7UKxrIdFGjzv%2B%2BMTUjS7kPbeDn77ndfP9%2Fx5CmqFGu48pbrJ4%2BV3nIReRXhmy3ZUG%2FpFV7kqWYrC3NRWm4LDXlTdvCUcsDvvmqIhl0EXQR9BDVR6vbY0qKpRVuLRiUYR%2BP%2BFi5CuEog7zRVEF6kPOVTaIa6k%2BAhhggxRIghwhcJQpMhNClCkyM8JEm5BVBO5abzC%2BxRw3EHYR6B1TKOcRpZUhlB1fAN8ODM%2FY4IIvWLIKbW34X5tzpSfsKFbjSpYAWXIweNBH%2BAskGL4i1wFLNZMLJovleyCnR4k6%2BHdGuWZbcT2j1dgggxf9fuIHRyNsjO3Tt37929PwphC50NAcybIaRNnH1vhaR6K7lDXoCx7s%2Fp%2Blve%2FxNtJvIjIkaSXmswtw2uHzPs0c8NT%2FZ8OM6GYzdpu0nbT1pzDP6EIlzJoqkFq6ic1tYrNovrBE2N0HafvfnXBOZKl6ticePts31kkcnJgvdsc7ziI9Mldv2e1aJB9lNc%2FDL17DBbwEczQiugO02xPvcwjrjdEu6vEvwjONk7aViyR4trR2A7ItsRapZ4hJpNPiQ1D78y5cVftpVmH6Qk3WemtG8KctvG4YGSFpHat6OydJ7x94oVNDBxx1pbIqFulB6SnQ%2BI9Y6ZprXyY1N%2BEMBz%2FTx4GH5qsvPNGXsbH869mNGO80x3hkU4qusOSffFEtZhNtEZAba8Vax%2FWWHFTIWH9mNaC925hCW9pxYRl5Rxpn3DDmYSsarFHamqpiC6kcFxZ2J9Gcc8w27yZ%2BtLhKC8%2FIlvBHkAeCoexv7mi9N%2BD4wPwZTh2Q%2BCX41rf7m4WZyNK3yjFSWKfiJKm4HN9j8AKGUdfg%3D%3D)
