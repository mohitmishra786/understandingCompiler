# Floats with fewer rules

## Question

What changes in a result if you allow the compiler to calculate as if floats were exact?

## Hint

There are two different permissions: to change the order, and to assume that some values
never appear.

## Explanation

`-ffast-math` contains both. The compiler may assume that there is no `NAN`, so the question
`isnan(x)` is always answered with no. Then a broken value gets into the sum.

## Answer

The last digits, and with `NAN` the whole result.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9kbFuwjAQhl%2Flr7skJEBhaKUAlXgBunQjDK7jBIvkjHzOFPHutRMk6FJ7OPu%2F7%2B63fINgzWwssSiOgzCVKFa5aCU1vWy0KIQSuWDbOxUvr4ZU21ca20768%2BL8WVJJyxm%2BzxqdlgRbQ7YtnJaVoYYX2OPH2YsmsCa2LoaKcdgfCvDFXGH8ArNlSXVrpR97JCo8xmMSZvdOOQx5UFrSUBLCmtLcd9jhbTNpEWmsrZ6kOlgmUTejGMIWFEKWpRMw1tVIXgxT8L7bHc0pTTE8kLiiWbbDA9n8zUfrLHsSb9PRad87GsuXSMaHp5ENZCDC9yrbXU2r3WMEQjWr93VI2aufZiPmX2vM2Vc7tfoQt%2Fx%2Frq4l%2B3mc0VPNKexfJ4WWUg%3D%3D)
