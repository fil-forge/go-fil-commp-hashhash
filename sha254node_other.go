//go:build !amd64

package commp

var hasSHANI = false

func sha254NodeSHANI(out, left, right *[32]byte) { panic("sha254NodeSHANI is amd64-only") }
