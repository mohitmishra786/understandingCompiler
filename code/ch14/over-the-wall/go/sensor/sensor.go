package sensor

// ANCHOR: sensor

// Celsius converts a reading. The sensor counts from 0 to 1023, and its
// zero lies at 64 degrees below zero.
func Celsius(raw int32) int32 {
	return raw/8 - 64
}

// ANCHOR_END: sensor
