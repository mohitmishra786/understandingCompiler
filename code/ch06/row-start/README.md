# A product that becomes a sum

## Question

The address of an element is `r * width + column`. Why does the listing contain
no multiplication?

## Hint

How does `r * width` change when `r` grows by 1?

## Explanation

It grows by `width`. So the compiler keeps the address of the current element in
a register and adds the length of a row in each round. The same idea turned
`3 * i` into additions in chapter 4.

## Answer

Because the address of the next row is the current one plus a constant.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp1k21v2jAQx7%2FKzXtDSAJJmFhFy77CJm3vMGoz4wSrzjmynaGN8t3nh6Sl7YYEOOe7%2Fz38LmdiuDFCoSGb3ZmIA9mUGZE1tkPdcrIhjGTEqEEz%2F%2FBRIJPDgcOdsQeBdnH8QpHicg4%2FjhxaLQ4gBTcgEDreKf0btDpB3Viu%2FSmDh5M42OMD4ND95NoAr9lxAfMlRae2%2FnRvgSk5dHhvhm7GXFXWadlV5S7mXj4DqbD1WiajCO8%2F4TokGV2jXkLxHP2nPFbZWsIWittob5SGWRQPVvd3F%2FK4U5omL8liYLoN7e40zGM6SMdU%2B1FQcztojO7OdKHoJslU1wvpOn%2BeNmFtua7cleptxEDyrxXkDarcas7zX5xZpcUfDrkb%2BpaVn8klm2KZJ1Wtypt%2FC1zF%2BscBtZIyl0r15kptP%2BlVr8i36hp9X7NHZ4euFuiZi65X2gIlTWcpCVuwbNUGlUApkFNsBmTjSL47mGE5dvtAM4sAJ07RyZNJIh5wrKiNg95so21WJN7oMWlvfEsoxkxR6RQVIc1DpnQEFIQu%2FueaUUA0lu2bnCVRMhTuEo61n8sMXAOrDMrCndx3VQQt0bzp9tkvgQ9bqCp4enrnUVx5FFMLfY2CzSg5ab%2BO7k2g5KVkN%2B7FN%2B1Kkehc1GO4%2B%2B9ytbKs1sWr5fC895e%2F6Z5Ksg%3D%3D)
