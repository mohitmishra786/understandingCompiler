# The compiler exchanges two stores

## Question

`offer` stores a price and then says that it is ready. In which order do the two
stores appear in the listing?

## Hint

Which of the two values takes longer to compute?

## Explanation

Inside of one thread nobody can see which of the two stores was first. So the
compiler may exchange them. GCC 16.2 does it on x86-64, and Clang 23.1.8 on Arm64.
The price needs two more instructions, and the 1 needs none.

An atomic store with `memory_order_relaxed` may still be exchanged with a store to
another variable. A store with `memory_order_release` may not.

## Answer

GCC on x86-64 stores `ready` first.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNrVkt1KAzEQhV9lGEFaTYWsYGVrfQUfwJUlJNM1mE2WJCsty7672R8rFNv7JlczZ2a%2Bc3E6DBSCdjZg%2Ft6hVphzhkbYqhUVYY4SGQbXejkUN9pK0yqClxCViK7W8uHztbCF1TZC47UkBp6EOmyG5rfTCtxuR34x6F%2FauLAsbFdYSG8ch%2B3UhjvgGdzDejOJ45Ek8lT3w62JVh45pZhJpThhleI%2F2rh4jjYfD9F5KmnfGC11XNweQQ2DmmrnD6XzKhE8GbEntby8PttjwM%2Bv9yfe%2FRV4JxFo9p7CIV3daEP%2BL0AoK%2F6UJck1cUoWrt4yWKXMbCVfY89%2B5%2BQQtOyRP18Y%2Fkj%2FB5Gp5ak%3D)
