# Who knows the address?

## Question

Can another function change a local variable?

## Hint

Only if it knows where the variable is.

## Explanation

`keep` is in another file and may store the address. After that every unknown call could change
`y`, so it is loaded again. `add_one` can be seen, and it does not store the address. So `y`
cannot change in `other`.

## Answer

Only if the address was given to somebody who may have kept it.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtUttOwzAM%2FRUrD6jtbuqQAG3qB%2FDEB1BUZalXIjqnSly0atq%2F43Qr4wnxQPISHx%2FZ59g5qYAhWEdBbV5PytZqk89Vq6npdYNqo4yaq%2BB6b2Lw6WwNH4hdYokh69JtSSPm%2BB19Ep8RKmmVjTSwASyBpjEPe9viEp4ZDnqAwM4jCA66rr2IWEK2KikWDkg8djimJZ1KAjkxHKCA4%2FYSjyruhnR7S%2B9wH0sWMFzBi6qJ4pF7TxNrNrLOUWxVaWZvdz1jVSUJOUutJUxT0ajZGhgtisrKEU7Ov4VlHcwKyKdi4vzKhF5G%2B9OgzKEGad4gy1j45rf9g9%2Bp%2FX9YlpUad%2BhkG%2F62dmWa%2FGEtKdfx5T%2BoxcsaFoHrwuSP6jyfeCZ%2Bj%2FV9%2FvQL%2BU3uF728wmc%3D)
