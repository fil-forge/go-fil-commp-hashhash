//go:build commpbench

package extrudinator

import "os"

// Benchmark builds only (-tags commpbench): COMMP_REDUCE=x16|shani|x8|scalar
// forces one reduce kernel, to compare them on the same machine. Forcing a
// kernel the CPU lacks crashes with SIGILL.
func init() {
	switch os.Getenv("COMMP_REDUCE") {
	case "x16":
		simdReduceFunc = reduceX16
	case "shani":
		simdReduceFunc = reduceSHANI
	case "x8":
		simdReduceFunc = reduceX8
	case "scalar":
		simdReduceFunc = nil
	}
}
