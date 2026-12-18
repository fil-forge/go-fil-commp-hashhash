package extrudinator

import "github.com/klauspost/cpuid/v2"

// hasSHANI is the same check sha256-simd makes before it uses SHA-NI
var hasSHANI = cpuid.CPU.Supports(cpuid.SHA, cpuid.SSSE3, cpuid.SSE4)

// sha254NodeSHANI sets out to SHA-256(left || right) with exactly two SHA-NI
// compressions: one over the 64 data bytes, and one over the padding block,
// which is the same for every 64-byte message and has its message schedule
// precomputed. It reads all of left and right before writing out, so out may
// alias either of them. The caller truncates the result to 254 bits.
//
//go:noescape
func sha254NodeSHANI(out, left, right *[32]byte)

// reduceSHANI has the same contract as the x16 and x8 kernels, one pair at a
// time: [L0|R0|L1|R1] -> [H0|H1], level after level, until n_pairs <= outPairCount
func reduceSHANI(buf []byte, byteLen, outPairCount int) {
	for nPairs := byteLen / 64; nPairs > outPairCount && nPairs >= 1; nPairs /= 2 {
		for i := 0; i < nPairs; i++ {
			sha254NodeSHANI((*[32]byte)(buf[i*32:]), (*[32]byte)(buf[i*64:]), (*[32]byte)(buf[i*64+32:]))
			buf[i*32+31] &= 0x3F
		}
	}
}
