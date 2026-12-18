package commp

import (
	"bytes"
	"io"
	"math/rand"
	"testing"

	sha256simd "github.com/minio/sha256-simd"
)

const bigBenchSize = 256 << 20 // 256 MiB of payload

// BenchmarkCommP256MiB measures whole-CommP throughput over 256 MiB of
// pseudo-random payload.
func BenchmarkCommP256MiB(b *testing.B) {
	data := make([]byte, bigBenchSize)
	rand.New(rand.NewSource(1)).Read(data) //nolint:gosec
	src := bytes.NewReader(data)
	cp := &Calc{}

	b.ReportAllocs()
	b.SetBytes(bigBenchSize)
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		if _, err := src.Seek(0, 0); err != nil {
			b.Fatal(err)
		}
		if _, err := io.Copy(cp, src); err != nil {
			b.Fatal(err)
		}
		if _, _, err := cp.Digest(); err != nil {
			b.Fatal(err)
		}
	}
}

// BenchmarkNodeHash measures one 64-byte -> 254-bit node hash as the tree
// workers perform it.
func BenchmarkNodeHash(b *testing.B) {
	var cp Calc
	h := sha256simd.New()
	slab := make([]byte, 64)
	rand.New(rand.NewSource(1)).Read(slab) //nolint:gosec

	b.SetBytes(64)
	b.ResetTimer()
	for i := 0; i < b.N; i++ {
		cp.hashSlab254(h, 0, false, slab)
	}
}

// BenchmarkCommPParallel runs one CommP per GOMAXPROCS goroutine at once, each
// over 64 MiB, so MB/s is the aggregate rate with every CPU busy.
func BenchmarkCommPParallel(b *testing.B) {
	const size = 64 << 20
	data := make([]byte, size)
	rand.New(rand.NewSource(1)).Read(data) //nolint:gosec

	b.ReportAllocs()
	b.SetBytes(size)
	b.ResetTimer()
	b.RunParallel(func(pb *testing.PB) {
		cp := &Calc{}
		for pb.Next() {
			if _, err := io.Copy(cp, bytes.NewReader(data)); err != nil {
				b.Error(err)
				return
			}
			if _, _, err := cp.Digest(); err != nil {
				b.Error(err)
				return
			}
		}
	})
}
