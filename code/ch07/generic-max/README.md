# One source, several functions

## Question

`largest` is written once and used for two types. How many functions are in the
program?

## Hint

Whole numbers and floats are compared with different instructions.

## Explanation

C++, Rust and Zig make one function for each type that is used. Each of them is
compiled as if you had written it for this type.

Go makes one function for each shape. `int`, `meters` and `seconds` look the same in
memory and share one function, and `float64` and `string` have their own. What
differs between types of the same shape is in a small table that the caller
passes along.

## Answer

Two in C++, Rust and Zig. In Go three for five types.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqdVV2PmzgU%2FSt3XamCCaQhMzvTMh8vlfa11SpvgJBDTGQVbGRMmk4m%2F73X2CQEZVba8oDt68v98DkcH0jL2pZL0ZI4ORC%2BIXEUkIqKbUe3jMSkmM1IQFrZqcIsNaubimoGT0VF2xZWL6nIc6q14utOszz3PCG5qLhgvp%2BKFVRUbVmrvQJTaFjBzT6ASootCNw%2BpALwWcEaXeAZ9skie7S2UirwekeOG9EjDk8gcJjNfOthHl6Ct094Bi99iNGOeU5R%2BRBVMd0p0W%2Bg5ZiKVLC9ZmhKydeUABd6qDjHuavaWK%2FV7aINLaKH8K%2BG3chuXbFTZLt0wd3e%2F4uPkBSybnjF1Bk4so3ul7gjG20BJeG3JYSlkKFWjIU7Vmip%2BCuztk4oWVVhJWXTQtjqzTNivVyQY3YMbMDlBRNU1%2BoxFT4kFmdPsB1TfpaK8lTr0yqG71RpTqtvagMz%2BCqbXy%2FePoaPySrzIXxB0F2XFdNQd%2FodDnzc4fHDfnB2oO8c4GPzCPHd49l8tFM3GAeH0IdEyLzG%2FiqGtTfdGjrR0pLBBXTnngwhctWaJm4cL26XCEkMXYuH2jeFllNbDjU82DhuK16wOC6VrHNFf%2BYNnk1rAfX%2FtBxLnMuKyvu7SUVo%2BbOKrlNMRdFisZiQbESZ2wvKbOWYMA0tfqAdasqF6ZjXjVQaPJzrlBR1kxI7LWttpr5x%2BvRpK%2BNBUpBinSiGRpIV4EdzJBhTbJN5e0iylW%2BJleqeCrHlk1kbMuUBMgdtCktkllSYT08IZUzue6SSXRuI7GskIQ45%2FavBphii1BqpcIaWISQbZ3GFm8493%2BbApAMgSYZOh9sAvgRwd%2FThr2f4Am9vo%2F2yklTf3x0W878DCCPrgwv0svWdXW0hhyiAB%2Bv2cBnK1XX4HMDSOny%2BEqVFQRfbQ0roOiUBks8NNCX2o94ynFZDBS%2B8lPxUvYJ19ZqplPinM0NA598xoK4Eeskf%2Fd77MlZFy%2FtLjo0YdnfBsFe%2BHVNsIMroP%2FFMBs1rBqhJBpkA8H9JMnch%2BWch2lH13kW0T6L5HHXrbfc2USJvYI4%2FFZ%2Fjf1w5PfEn0oKtmD85ucmuqstIWib3Qu%2BIFc%2FnIvPfz%2BH0YppmIhkjvZik6R0v01zH73URPUQTiYB%2FWcVoy%2F6hmDIsZc11WCpas7BByJCxBuHs%2BBu5kM8D)
