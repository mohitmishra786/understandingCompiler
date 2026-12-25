package digits

import "testing"

func digits(n uint32) int {
	count := 1
	for ; n > 9; n /= 10 {
		count++
	}
	return count
}

func TestDigits(t *testing.T) {
	for n, want := range map[uint32]int{0: 1, 9: 1, 10: 2, 271828: 6} {
		if digits(n) != want {
			t.Errorf("digits(%d) = %d", n, digits(n))
		}
	}
}

// ANCHOR: bench
func BenchmarkDigits(b *testing.B) {
	n := uint32(271828)
	for b.Loop() {
		digits(n)
	}
}

// ANCHOR_END: bench
