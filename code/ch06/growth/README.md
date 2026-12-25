# A product of many numbers

## Question

A price changes by a factor each day. How long does the loop take that
multiplies all the factors? Count the instructions first, then look for what
each of them has to wait for.

## Hint

The product of one round is an input of the next round.

## Explanation

The loop has four instructions, and a modern processor can start four and more
in each cycle. It still needs three or four cycles for each round, because the
multiplication needs the product of the round before and takes that long
itself. The counter, the comparison and the jump run beside it and cost
nothing extra.

The five languages say the same thing in five ways. All of them must multiply
in the order of the source, because the result of a product of floats depends
on the order.

## Answer

As long as one multiplication for each number, whatever else the loop does.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqVVNuO2zYQ%2FZWpAhSSLGkluZsUyu4CRYG%2BNij6ZhkGQ1NeItRQIKmss5d%2F71AXW15sgoYPusxwhjPnnOFTYIW1UqMNqs1TIPdBVSSBYnjo2UEEVcCDJLC6N9z%2FXMXwB3RGcgH8nvYIC5%2B%2FAYOGcacNCMbvYc%2B%2BZfDv%2FbwD9FdhAL3ZVhBf1dgozRwcjH5w9yGnkx2MpnhMk4DSeACManyqEWiNbqcdU3ALxcfJSieGw1ZJ1vwjvW4A6bVaReMOv8ao%2BHaqcSO3U7gRrjc4%2Bsn0UiN1ynXbSSXMGY2AH4r3Jbl050aYgvTvEtIGddqj0UqlSuvOQmrd%2FpYXH4KXZI7kHsdyXfz%2BU%2BHbOUF5ScRqtaTinUSu%2Br2Am6ZH7nMzdVfj2Yx9K4gpstUojk5Qr3XwZx3AEv8d77r%2Fx8EEF1VZVYzzvu0VcyKct08KWAEmUGR5k5wZeGMNWSiDk52Swt7chVH0Iw7epmBAbLUq8wVm6wvMTG%2FdErQGZ92N9Vbw66ZZl9sI0jugD5gFN3gzSaiFUdYZve%2B5C6OhQsJ4g3rX0ilKbGvs%2Bs%2FQo2WNgEuY57N2xp6Oiyes12UCWEFv5aN4ffhU4YCRVTRrVdUY3e4Me9h1zDh7Ah2j6AegmaLI8%2FwVbAuofruA6qCXQHWMfyE7tEyib1m2nTaOOmtaVwfecnV10BVqiUqioKEmEV5iC5vtIKl1GcH04Tus3TiR1e1sDYvIm%2F047xI4eo8Zbo4pzxA0h9EgH%2F2%2FJ8ItR3jiZqjDVx1GY%2BCYxPqsp4Keiuw6gdw%2F1l6u5fWQTjZzByhVBL%2FQVQPPz5dd2dGeXccUHq9jHzxX2DGUPKyDB%2BNnZ1JNHUSnegm87JOR6BTSNv1l8H1f9Koo31%2Fyt2Dv%2BoK9R3lY0ieOA11nCZL%2FpMFNvH1ThQsJfmVmRLUarK%2Fu3OkmzbMMaXKej8%2FnS%2Fb4k5frY158KF5JFP4RSjAr%2FmJUY9roVrq0MawVaUdyownzKGxf%2FgNsMzB4)
