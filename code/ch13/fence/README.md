# A fence in the room

## Question

The two people of `one-room` again. Repair it without changing the store and the load.

## Hint

Something between the two lines has to wait.

## Explanation

`atomic_thread_fence(memory_order_seq_cst)` stands between the store and the load.
GCC 16.2 and Clang 23.1.8 use a `lock or` that adds nothing to a place on the stack.
On Arm64 it is `dmb ish`.

## Answer

With a fence between the two lines.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNp9Ul1rwjAU%2FSuXDEZ1VdoOxogfMHzak7A9rlJqetVAe1OTFDbE%2F77UVFbnZt%2FSnHtPzseBGTRGKjKMfxyYLBiPQ1bmtG3yLTLOxMMDC5lRjRbt8U6SKJsCYZpbVUkxTyklY3MrBayVKgHJog6MLTj3iKkkO4f7ShKGIByRhetbZXeoBykdUgL3teCxsUpjEIceXmGl9FemdIE601jmn1gMJh7e25fZnca8yDZIAoPrSYP7TBh7ntRoG01woh%2BXKi%2BC%2F8lgNoPIzR1byfjpZBKkbJGynvBM1PW1%2BOFN8cNf4rs3eSO70Q7j2V0eQlW1LFH%2FpMa28VPiblRtfZps5JhmLr4kgtEyYcewA4o23eQxfr6JXp3xyUUddGNsvw%2BNQa%2FIfJE46%2BL8cPI%2FhJfT%2BfUxCWHZmilpy%2FnwOGktvPsglVVudYmrlOpmDRembjoLMm2C1gQO971tJz%2F6vwYwmvsg%2FuzQ22VjfD3ecb%2F46UKvBG%2F9yG94ruM4iqJLH5etd6vjN3FKHsg%3D)
