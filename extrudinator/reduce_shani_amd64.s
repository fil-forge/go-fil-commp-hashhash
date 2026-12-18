#include "textflag.h"

// SHA-256 round constants
DATA K<>+0x00(SB)/4, $0x428a2f98
DATA K<>+0x04(SB)/4, $0x71374491
DATA K<>+0x08(SB)/4, $0xb5c0fbcf
DATA K<>+0x0c(SB)/4, $0xe9b5dba5
DATA K<>+0x10(SB)/4, $0x3956c25b
DATA K<>+0x14(SB)/4, $0x59f111f1
DATA K<>+0x18(SB)/4, $0x923f82a4
DATA K<>+0x1c(SB)/4, $0xab1c5ed5
DATA K<>+0x20(SB)/4, $0xd807aa98
DATA K<>+0x24(SB)/4, $0x12835b01
DATA K<>+0x28(SB)/4, $0x243185be
DATA K<>+0x2c(SB)/4, $0x550c7dc3
DATA K<>+0x30(SB)/4, $0x72be5d74
DATA K<>+0x34(SB)/4, $0x80deb1fe
DATA K<>+0x38(SB)/4, $0x9bdc06a7
DATA K<>+0x3c(SB)/4, $0xc19bf174
DATA K<>+0x40(SB)/4, $0xe49b69c1
DATA K<>+0x44(SB)/4, $0xefbe4786
DATA K<>+0x48(SB)/4, $0x0fc19dc6
DATA K<>+0x4c(SB)/4, $0x240ca1cc
DATA K<>+0x50(SB)/4, $0x2de92c6f
DATA K<>+0x54(SB)/4, $0x4a7484aa
DATA K<>+0x58(SB)/4, $0x5cb0a9dc
DATA K<>+0x5c(SB)/4, $0x76f988da
DATA K<>+0x60(SB)/4, $0x983e5152
DATA K<>+0x64(SB)/4, $0xa831c66d
DATA K<>+0x68(SB)/4, $0xb00327c8
DATA K<>+0x6c(SB)/4, $0xbf597fc7
DATA K<>+0x70(SB)/4, $0xc6e00bf3
DATA K<>+0x74(SB)/4, $0xd5a79147
DATA K<>+0x78(SB)/4, $0x06ca6351
DATA K<>+0x7c(SB)/4, $0x14292967
DATA K<>+0x80(SB)/4, $0x27b70a85
DATA K<>+0x84(SB)/4, $0x2e1b2138
DATA K<>+0x88(SB)/4, $0x4d2c6dfc
DATA K<>+0x8c(SB)/4, $0x53380d13
DATA K<>+0x90(SB)/4, $0x650a7354
DATA K<>+0x94(SB)/4, $0x766a0abb
DATA K<>+0x98(SB)/4, $0x81c2c92e
DATA K<>+0x9c(SB)/4, $0x92722c85
DATA K<>+0xa0(SB)/4, $0xa2bfe8a1
DATA K<>+0xa4(SB)/4, $0xa81a664b
DATA K<>+0xa8(SB)/4, $0xc24b8b70
DATA K<>+0xac(SB)/4, $0xc76c51a3
DATA K<>+0xb0(SB)/4, $0xd192e819
DATA K<>+0xb4(SB)/4, $0xd6990624
DATA K<>+0xb8(SB)/4, $0xf40e3585
DATA K<>+0xbc(SB)/4, $0x106aa070
DATA K<>+0xc0(SB)/4, $0x19a4c116
DATA K<>+0xc4(SB)/4, $0x1e376c08
DATA K<>+0xc8(SB)/4, $0x2748774c
DATA K<>+0xcc(SB)/4, $0x34b0bcb5
DATA K<>+0xd0(SB)/4, $0x391c0cb3
DATA K<>+0xd4(SB)/4, $0x4ed8aa4a
DATA K<>+0xd8(SB)/4, $0x5b9cca4f
DATA K<>+0xdc(SB)/4, $0x682e6ff3
DATA K<>+0xe0(SB)/4, $0x748f82ee
DATA K<>+0xe4(SB)/4, $0x78a5636f
DATA K<>+0xe8(SB)/4, $0x84c87814
DATA K<>+0xec(SB)/4, $0x8cc70208
DATA K<>+0xf0(SB)/4, $0x90befffa
DATA K<>+0xf4(SB)/4, $0xa4506ceb
DATA K<>+0xf8(SB)/4, $0xbef9a3f7
DATA K<>+0xfc(SB)/4, $0xc67178f2
GLOBL K<>(SB), RODATA|NOPTR, $256

// K[i] + W[i] for the second block of a 64-byte message, which is always the
// same: 0x80, 55 zero bytes, then the 64-bit big-endian bit length 512
DATA padKW<>+0x00(SB)/4, $0xc28a2f98
DATA padKW<>+0x04(SB)/4, $0x71374491
DATA padKW<>+0x08(SB)/4, $0xb5c0fbcf
DATA padKW<>+0x0c(SB)/4, $0xe9b5dba5
DATA padKW<>+0x10(SB)/4, $0x3956c25b
DATA padKW<>+0x14(SB)/4, $0x59f111f1
DATA padKW<>+0x18(SB)/4, $0x923f82a4
DATA padKW<>+0x1c(SB)/4, $0xab1c5ed5
DATA padKW<>+0x20(SB)/4, $0xd807aa98
DATA padKW<>+0x24(SB)/4, $0x12835b01
DATA padKW<>+0x28(SB)/4, $0x243185be
DATA padKW<>+0x2c(SB)/4, $0x550c7dc3
DATA padKW<>+0x30(SB)/4, $0x72be5d74
DATA padKW<>+0x34(SB)/4, $0x80deb1fe
DATA padKW<>+0x38(SB)/4, $0x9bdc06a7
DATA padKW<>+0x3c(SB)/4, $0xc19bf374
DATA padKW<>+0x40(SB)/4, $0x649b69c1
DATA padKW<>+0x44(SB)/4, $0xf0fe4786
DATA padKW<>+0x48(SB)/4, $0x0fe1edc6
DATA padKW<>+0x4c(SB)/4, $0x240cf254
DATA padKW<>+0x50(SB)/4, $0x4fe9346f
DATA padKW<>+0x54(SB)/4, $0x6cc984be
DATA padKW<>+0x58(SB)/4, $0x61b9411e
DATA padKW<>+0x5c(SB)/4, $0x16f988fa
DATA padKW<>+0x60(SB)/4, $0xf2c65152
DATA padKW<>+0x64(SB)/4, $0xa88e5a6d
DATA padKW<>+0x68(SB)/4, $0xb019fc65
DATA padKW<>+0x6c(SB)/4, $0xb9d99ec7
DATA padKW<>+0x70(SB)/4, $0x9a1231c3
DATA padKW<>+0x74(SB)/4, $0xe70eeaa0
DATA padKW<>+0x78(SB)/4, $0xfdb1232b
DATA padKW<>+0x7c(SB)/4, $0xc7353eb0
DATA padKW<>+0x80(SB)/4, $0x3069bad5
DATA padKW<>+0x84(SB)/4, $0xcb976d5f
DATA padKW<>+0x88(SB)/4, $0x5a0f118f
DATA padKW<>+0x8c(SB)/4, $0xdc1eeefd
DATA padKW<>+0x90(SB)/4, $0x0a35b689
DATA padKW<>+0x94(SB)/4, $0xde0b7a04
DATA padKW<>+0x98(SB)/4, $0x58f4ca9d
DATA padKW<>+0x9c(SB)/4, $0xe15d5b16
DATA padKW<>+0xa0(SB)/4, $0x007f3e86
DATA padKW<>+0xa4(SB)/4, $0x37088980
DATA padKW<>+0xa8(SB)/4, $0xa507ea32
DATA padKW<>+0xac(SB)/4, $0x6fab9537
DATA padKW<>+0xb0(SB)/4, $0x17406110
DATA padKW<>+0xb4(SB)/4, $0x0d8cd6f1
DATA padKW<>+0xb8(SB)/4, $0xcdaa3b6d
DATA padKW<>+0xbc(SB)/4, $0xc0bbbe37
DATA padKW<>+0xc0(SB)/4, $0x83613bda
DATA padKW<>+0xc4(SB)/4, $0xdb48a363
DATA padKW<>+0xc8(SB)/4, $0x0b02e931
DATA padKW<>+0xcc(SB)/4, $0x6fd15ca7
DATA padKW<>+0xd0(SB)/4, $0x521afaca
DATA padKW<>+0xd4(SB)/4, $0x31338431
DATA padKW<>+0xd8(SB)/4, $0x6ed41a95
DATA padKW<>+0xdc(SB)/4, $0x6d437890
DATA padKW<>+0xe0(SB)/4, $0xc39c91f2
DATA padKW<>+0xe4(SB)/4, $0x9eccabbd
DATA padKW<>+0xe8(SB)/4, $0xb5c9a0e6
DATA padKW<>+0xec(SB)/4, $0x532fb63c
DATA padKW<>+0xf0(SB)/4, $0xd2c741c6
DATA padKW<>+0xf4(SB)/4, $0x07237ea3
DATA padKW<>+0xf8(SB)/4, $0xa4954b68
DATA padKW<>+0xfc(SB)/4, $0x4c191d76
GLOBL padKW<>(SB), RODATA|NOPTR, $256

// SHA-256 initial hash value, in the ABEF / CDGH lane order SHA256RNDS2 uses
DATA ivABEF<>+0x00(SB)/4, $0x9b05688c
DATA ivABEF<>+0x04(SB)/4, $0x510e527f
DATA ivABEF<>+0x08(SB)/4, $0xbb67ae85
DATA ivABEF<>+0x0c(SB)/4, $0x6a09e667
GLOBL ivABEF<>(SB), RODATA|NOPTR, $16

DATA ivCDGH<>+0x00(SB)/4, $0x5be0cd19
DATA ivCDGH<>+0x04(SB)/4, $0x1f83d9ab
DATA ivCDGH<>+0x08(SB)/4, $0xa54ff53a
DATA ivCDGH<>+0x0c(SB)/4, $0x3c6ef372
GLOBL ivCDGH<>(SB), RODATA|NOPTR, $16

// byte swap within each 32-bit lane
DATA bswapMask<>+0x00(SB)/8, $0x0405060700010203
DATA bswapMask<>+0x08(SB)/8, $0x0c0d0e0f08090a0b
GLOBL bswapMask<>(SB), RODATA|NOPTR, $16

// Register usage
// X0      K+W for the next 4 rounds
// X1      scratch
// X2, X3  working state, ABEF and CDGH
// X4-X7   message schedule, 16 bytes each
// X12-X13 state saved for the feed-forward add
// X15     byte swap mask

// 4 rounds of the data block, also advancing the message schedule:
// m1 holds the words for these rounds, m2 is completed by SHA256MSG2,
// m0 is started by SHA256MSG1
#define ROUNDS_SCHED(koff, m0, m1, m2) \
	MOVOU       koff(BX), X0 \
	PADDL       m1, X0 \
	SHA256RNDS2 X0, X2, X3 \
	MOVO        m1, X1 \
	PALIGNR     $4, m0, X1 \
	PADDL       X1, m2 \
	SHA256MSG2  m1, m2 \
	PSHUFD      $0x4e, X0, X0 \
	SHA256RNDS2 X0, X3, X2 \
	SHA256MSG1  m1, m0

// 4 rounds of the padding block, from the precomputed K+W table
#define ROUNDS_PAD(koff) \
	MOVOU       padKW<>+koff(SB), X0 \
	SHA256RNDS2 X0, X2, X3 \
	PSHUFD      $0x4e, X0, X0 \
	SHA256RNDS2 X0, X3, X2

// func sha254NodeSHANI(out, left, right *[32]byte)
// out = SHA-256(left || right); out may alias left or right
TEXT ·sha254NodeSHANI(SB), NOSPLIT, $0-24
	MOVQ out+0(FP), DI
	MOVQ left+8(FP), SI
	MOVQ right+16(FP), DX
	LEAQ K<>(SB), BX

	MOVOU bswapMask<>(SB), X15
	MOVOU ivABEF<>(SB), X2
	MOVOU ivCDGH<>(SB), X3

	MOVOU  (SI), X4
	MOVOU  16(SI), X5
	MOVOU  (DX), X6
	MOVOU  16(DX), X7
	PSHUFB X15, X4
	PSHUFB X15, X5
	PSHUFB X15, X6
	PSHUFB X15, X7

	// block 1, the 64 bytes of data

	// rounds 0-3
	MOVOU       (BX), X0
	PADDL       X4, X0
	SHA256RNDS2 X0, X2, X3
	PSHUFD      $0x4e, X0, X0
	SHA256RNDS2 X0, X3, X2

	// rounds 4-7
	MOVOU       16(BX), X0
	PADDL       X5, X0
	SHA256RNDS2 X0, X2, X3
	PSHUFD      $0x4e, X0, X0
	SHA256RNDS2 X0, X3, X2
	SHA256MSG1  X5, X4

	// rounds 8-11
	MOVOU       32(BX), X0
	PADDL       X6, X0
	SHA256RNDS2 X0, X2, X3
	PSHUFD      $0x4e, X0, X0
	SHA256RNDS2 X0, X3, X2
	SHA256MSG1  X6, X5

	ROUNDS_SCHED(48, X6, X7, X4) // rounds 12-15
	ROUNDS_SCHED(64, X7, X4, X5) // rounds 16-19
	ROUNDS_SCHED(80, X4, X5, X6) // rounds 20-23
	ROUNDS_SCHED(96, X5, X6, X7) // rounds 24-27
	ROUNDS_SCHED(112, X6, X7, X4) // rounds 28-31
	ROUNDS_SCHED(128, X7, X4, X5) // rounds 32-35
	ROUNDS_SCHED(144, X4, X5, X6) // rounds 36-39
	ROUNDS_SCHED(160, X5, X6, X7) // rounds 40-43
	ROUNDS_SCHED(176, X6, X7, X4) // rounds 44-47
	ROUNDS_SCHED(192, X7, X4, X5) // rounds 48-51

	// rounds 52-55
	MOVOU       208(BX), X0
	PADDL       X5, X0
	SHA256RNDS2 X0, X2, X3
	MOVO        X5, X1
	PALIGNR     $4, X4, X1
	PADDL       X1, X6
	SHA256MSG2  X5, X6
	PSHUFD      $0x4e, X0, X0
	SHA256RNDS2 X0, X3, X2

	// rounds 56-59
	MOVOU       224(BX), X0
	PADDL       X6, X0
	SHA256RNDS2 X0, X2, X3
	MOVO        X6, X1
	PALIGNR     $4, X5, X1
	PADDL       X1, X7
	SHA256MSG2  X6, X7
	PSHUFD      $0x4e, X0, X0
	SHA256RNDS2 X0, X3, X2

	// rounds 60-63
	MOVOU       240(BX), X0
	PADDL       X7, X0
	SHA256RNDS2 X0, X2, X3
	PSHUFD      $0x4e, X0, X0
	SHA256RNDS2 X0, X3, X2

	MOVOU ivABEF<>(SB), X12
	MOVOU ivCDGH<>(SB), X13
	PADDL X12, X2
	PADDL X13, X3

	// block 2, the constant padding block
	MOVO X2, X12
	MOVO X3, X13

	ROUNDS_PAD(0)
	ROUNDS_PAD(16)
	ROUNDS_PAD(32)
	ROUNDS_PAD(48)
	ROUNDS_PAD(64)
	ROUNDS_PAD(80)
	ROUNDS_PAD(96)
	ROUNDS_PAD(112)
	ROUNDS_PAD(128)
	ROUNDS_PAD(144)
	ROUNDS_PAD(160)
	ROUNDS_PAD(176)
	ROUNDS_PAD(192)
	ROUNDS_PAD(208)
	ROUNDS_PAD(224)
	ROUNDS_PAD(240)

	PADDL X12, X2
	PADDL X13, X3

	// ABEF / CDGH back to ABCD / EFGH, then to big-endian bytes
	PSHUFD  $0x4e, X3, X0
	PBLENDW $0xf0, X2, X0
	PSHUFD  $0x4e, X2, X1
	PBLENDW $0x0f, X3, X1
	PSHUFD  $0x1b, X0, X0
	PSHUFD  $0x1b, X1, X1
	PSHUFB  X15, X0
	PSHUFB  X15, X1

	MOVOU X0, (DI)
	MOVOU X1, 16(DI)
	RET
