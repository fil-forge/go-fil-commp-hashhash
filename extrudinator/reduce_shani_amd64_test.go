package extrudinator

import (
	"bytes"
	"crypto/sha256"
	"math/rand"
	"testing"
)

func TestSHA254NodeMatchesSHA256(t *testing.T) {
	if !hasSHANI {
		t.Skip("CPU has no SHA-NI")
	}

	rng := rand.New(rand.NewSource(1)) //nolint:gosec
	var buf [64]byte
	for i := 0; i < 100000; i++ {
		switch i {
		case 0:
			buf = [64]byte{}
		case 1:
			copy(buf[:], bytes.Repeat([]byte{0xFF}, 64))
		default:
			rng.Read(buf[:])
		}
		want := sha256.Sum256(buf[:])

		var out [32]byte
		sha254NodeSHANI(&out, (*[32]byte)(buf[:32]), (*[32]byte)(buf[32:]))
		if out != want {
			t.Fatalf("input %X: got %X, want %X", buf, out, want)
		}

		// out aliasing left, as reduceSHANI calls it
		l, r := *(*[32]byte)(buf[:32]), *(*[32]byte)(buf[32:])
		sha254NodeSHANI(&l, &l, &r)
		if l != want {
			t.Fatalf("aliased left, input %X: got %X, want %X", buf, l, want)
		}

		// out aliasing right
		l, r = *(*[32]byte)(buf[:32]), *(*[32]byte)(buf[32:])
		sha254NodeSHANI(&r, &l, &r)
		if r != want {
			t.Fatalf("aliased right, input %X: got %X, want %X", buf, r, want)
		}
	}
}

func TestReduceSHANIMatchesScalar(t *testing.T) {
	if !hasSHANI {
		t.Skip("CPU has no SHA-NI")
	}

	rng := rand.New(rand.NewSource(2)) //nolint:gosec
	for nPairs := 1; nPairs <= 1<<14; nPairs *= 2 {
		in := make([]byte, nPairs*64)
		rng.Read(in)
		for _, outPairs := range []int{0, 1, nPairs / 2, nPairs / 4} {
			got := append([]byte(nil), in...)
			want := append([]byte(nil), in...)
			reduceSHANI(got, len(in), outPairs)
			pairwiseReduceScalar(want, len(in), outPairs)
			if !bytes.Equal(got, want) {
				t.Fatalf("%d pairs down to %d: SHA-NI and scalar results differ", nPairs, outPairs)
			}
		}
	}
}
