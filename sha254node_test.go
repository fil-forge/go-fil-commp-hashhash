package commp

import (
	"bytes"
	"crypto/sha256"
	"fmt"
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

		// out aliasing left, as hashSlab254 calls it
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

// commPSizes lists payload sizes around every boundary the tree cares about:
// the short-input path, single quads, powers of two, and payloads that fill a
// power-of-two padded piece exactly.
func commPSizes() []int {
	sizes := []int{0, 1, 2, 31, 32, 33, 63, 64, 65, 126, 127, 128, 129, 253, 254, 255, 256, 381, 508, 1016}
	for k := 8; k <= 27; k++ {
		p := 1 << k
		fill := p / 128 * 127 // payload that pads to exactly p bytes
		sizes = append(sizes, p-1, p, p+1, fill-1, fill, fill+1)
	}
	rng := rand.New(rand.NewSource(42)) //nolint:gosec
	for i := 0; i < 40; i++ {
		sizes = append(sizes, rng.Intn(1<<(10+rng.Intn(16))))
	}
	return sizes
}

// TestCommPSHANIMatchesGeneric computes every CommP twice, with and without
// the SHA-NI node hash, and requires identical commitments and sizes.
func TestCommPSHANIMatchesGeneric(t *testing.T) {
	if !hasSHANI {
		t.Skip("CPU has no SHA-NI")
	}
	defer func() { hasSHANI = true }()

	sizes := commPSizes()
	if testing.Short() {
		var short []int
		for _, s := range sizes {
			if s <= 1<<24 {
				short = append(short, s)
			}
		}
		sizes = short
	}

	maxSize := 0
	for _, s := range sizes {
		if s > maxSize {
			maxSize = s
		}
	}
	data := make([]byte, maxSize)
	rand.New(rand.NewSource(7)).Read(data) //nolint:gosec

	digest := func(useSHANI bool, in []byte) ([]byte, uint64, *SnapshotLayer) {
		hasSHANI = useSHANI
		cp := NewCalcWithSnapshot(3)
		if _, err := cp.Write(in); err != nil {
			t.Fatal(err)
		}
		commP, size, snap, err := cp.DigestWithSnapshot()
		if err != nil {
			t.Fatal(err)
		}
		return commP, size, snap
	}

	for _, size := range sizes {
		in := data[:size]
		gotP, gotSize, gotSnap := digest(true, in)
		wantP, wantSize, wantSnap := digest(false, in)
		if !bytes.Equal(gotP, wantP) || gotSize != wantSize {
			t.Fatalf("size %d: SHA-NI commP %X / %d, generic %X / %d", size, gotP, gotSize, wantP, wantSize)
		}
		if fmt.Sprint(gotSnap) != fmt.Sprint(wantSnap) {
			t.Fatalf("size %d: snapshot layers differ", size)
		}
	}
}
