# A struct without gaps

## Question

A sensor sends 7 bytes: a kind, a value of 4 bytes and a battery level of 2. Can
a struct describe exactly these bytes?

## Hint

Tell the compiler not to leave gaps. What does it have to assume about the
address of the value then?

## Explanation

With `packed` the value lies at offset 1. On x86-64 and Arm64 an ordinary load
can read it. With `-mstrict-align` GCC may not use such loads, and it puts the
value together from single bytes.

The danger is the address of the field. An `int *` promises an aligned address
to everybody who uses it, and this one is not. Rust refuses to make such a
reference.

## Answer

Yes, with `packed`. Read the fields by value and never keep their addresses.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqNkdFu2zAMRX%2BFUIHByZw2doG0cLa89AMG7DUKDEdmUqMOZVBSsSDwv49KFHTZw1a98Yq6ujw8KYfOdZacqtYn1bWqKnLVN7QPzR5VpYzKlbOBTSzuOjJ9aBG%2BOd925O9fV5o0Oc%2FBeKjrxnvutsFjXWfZ0Jg3bCcTYGykeQ8nTSAnyMPn2sNbR%2B3yQ3osRXtv%2BoB%2FiMVCxK3YIh9FHpfwMIUn2B49uhwaB%2F4Vj9Awd%2B8IO7aHKIBDcpZh%2BqDp1rm2u8zIrB5S5Gu0KU%2BWcZLPt2tK4zD6wAQ8W13Dj5oEmrGHoeuRP8Aqsy8WpVzZwV%2BIq9mPEmbC8rspntS4GfNLZ3mzAg7O32xhzThw9pJDQrzRNITtNeTPW9wRcwXhOb%2BU55BSP5ZJSHRFKhb5ObymuzXZ%2BiAJekze%2BEuaCLR60Qp2lPiwy7iCL%2BnHCcxW0fj6M9%2Bfuz7taWV37P5rGgeKq4%2FiV6nTAEn6B34uivl8%2Fhf%2FSH0z%2Fgb0YgFP)
