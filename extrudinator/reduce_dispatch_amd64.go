package extrudinator

import "golang.org/x/sys/cpu"

var simdReduceFunc = pickReduce()

// pickReduce chooses the pairwise reduce kernel once, from the CPU flags:
// AVX-512 x16, then SHA-NI, then AVX2 x8
func pickReduce() func([]byte, int, int) {
	switch {
	case canReduceAVX512():
		return reduceX16
	case hasSHANI:
		return reduceSHANI
	case cpu.X86.HasAVX2:
		return reduceX8
	}
	return nil
}

func HasSIMDReduce() bool { return simdReduceFunc != nil }

func PairwiseReduceBuffer(buf []byte, byteLen, outPairCount int) {
	if simdReduceFunc != nil {
		simdReduceFunc(buf, byteLen, outPairCount)
		return
	}

	pairwiseReduceScalar(buf, byteLen, outPairCount)
}
