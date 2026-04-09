	.file	"gf2x.c"
	.text
	.globl	PQCLEAN_HQC128_CLEAN_vect_mul   // -- Begin function PQCLEAN_HQC128_CLEAN_vect_mul
	.p2align	2
	.type	PQCLEAN_HQC128_CLEAN_vect_mul,@function
PQCLEAN_HQC128_CLEAN_vect_mul:          // @PQCLEAN_HQC128_CLEAN_vect_mul
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	sub	sp, sp, #5, lsl #12             // =20480
	sub	sp, sp, #1680
	mov	x19, x0
	add	x0, sp, #1, lsl #12             // =4096
	mov	x20, x2
	mov	x21, x1
	add	x0, x0, #336
	mov	w1, wzr
	mov	w2, #17728                      // =0x4540
	bl	memset
	mov	x0, sp
	mov	w1, wzr
	mov	w2, #4432                       // =0x1150
	mov	x22, sp
	bl	memset
	add	x4, sp, #1, lsl #12             // =4096
	mov	x0, sp
	mov	x1, x21
	add	x4, x4, #336
	mov	x2, x20
	mov	w3, #277                        // =0x115
	bl	karatsuba
	mov	x8, xzr
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	add	x9, x22, x8
	ldr	q0, [x9, #2208]
	ldr	q1, [x9, #2224]
	add	x10, x9, #2216
	add	x11, x9, #2232
	ldp	q3, q4, [x9]
	ushr	v0.2d, v0.2d, #5
	ushr	v1.2d, v1.2d, #5
	ldr	q2, [x10]
	ldr	q5, [x11]
	add	x9, x19, x8
	add	x8, x8, #32
	shl	v2.2d, v2.2d, #59
	cmp	x8, #2208
	eor	v0.16b, v3.16b, v0.16b
	shl	v3.2d, v5.2d, #59
	eor	v1.16b, v4.16b, v1.16b
	eor	v0.16b, v0.16b, v2.16b
	eor	v1.16b, v1.16b, v3.16b
	stp	q0, q1, [x9]
	b.ne	.LBB0_1
// %bb.2:
	ldr	w8, [sp, #4416]
	ldr	w9, [sp, #2208]
	eor	w8, w9, w8, lsr #5
	and	x8, x8, #0x1f
	str	x8, [x19, #2208]
	add	sp, sp, #5, lsl #12             // =20480
	add	sp, sp, #1680
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	PQCLEAN_HQC128_CLEAN_vect_mul, .Lfunc_end0-PQCLEAN_HQC128_CLEAN_vect_mul
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function karatsuba
.LCPI1_0:
	.xword	2                               // 0x2
	.xword	1                               // 0x1
.LCPI1_1:
	.xword	1                               // 0x1
	.xword	2                               // 0x2
.LCPI1_2:
	.xword	12                              // 0xc
	.xword	7                               // 0x7
.LCPI1_3:
	.xword	11                              // 0xb
	.xword	13                              // 0xd
.LCPI1_4:
	.xword	6                               // 0x6
	.xword	10                              // 0xa
.LCPI1_5:
	.xword	8                               // 0x8
	.xword	3                               // 0x3
.LCPI1_6:
	.xword	14                              // 0xe
	.xword	15                              // 0xf
.LCPI1_7:
	.xword	5                               // 0x5
	.xword	9                               // 0x9
.LCPI1_8:
	.xword	4                               // 0x4
	.xword	8                               // 0x8
.LCPI1_9:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.text
	.p2align	2
	.type	karatsuba,@function
karatsuba:                              // @karatsuba
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	stp	d15, d14, [sp, #128]            // 16-byte Folded Spill
	stp	d13, d12, [sp, #144]            // 16-byte Folded Spill
	stp	d11, d10, [sp, #160]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #176]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #208]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            // 16-byte Folded Spill
	add	x29, sp, #192
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	.cfi_remember_state
	mov	x28, x2
	mov	x27, x1
	cmp	x3, #1
	b.ne	.LBB1_4
// %bb.1:
	ldr	x8, [x28]
	adrp	x9, .LCPI1_0
	adrp	x10, .LCPI1_1
	ldr	q1, [x9, :lo12:.LCPI1_0]
	adrp	x12, .LCPI1_2
	adrp	x13, .LCPI1_3
	and	x11, x8, #0xfffffffffffffff
	ldr	q4, [x12, :lo12:.LCPI1_2]
	ldr	x9, [x27]
	dup	v0.2d, x11
	ldr	q5, [x13, :lo12:.LCPI1_3]
	adrp	x14, .LCPI1_4
	ldr	q6, [x14, :lo12:.LCPI1_4]
	and	x14, x9, #0xf
	adrp	x17, .LCPI1_5
	adrp	x18, .LCPI1_6
	lsl	x15, x11, #3
	dup	v16.2d, x14
	ushl	v24.2d, v0.2d, v1.2d
	ldr	q1, [x10, :lo12:.LCPI1_1]
	adrp	x10, .LCPI1_7
	ldr	q2, [x10, :lo12:.LCPI1_7]
	ldr	q17, [x17, :lo12:.LCPI1_5]
	ldr	q18, [x18, :lo12:.LCPI1_6]
	cmeq	v6.2d, v16.2d, v6.2d
	cmeq	v4.2d, v16.2d, v4.2d
	cmeq	v5.2d, v16.2d, v5.2d
	eor	v3.16b, v24.16b, v0.16b
	cmeq	v19.2d, v16.2d, v2.2d
	cmeq	v17.2d, v16.2d, v17.2d
	cmeq	v18.2d, v16.2d, v18.2d
	str	q0, [sp, #96]                   // 16-byte Folded Spill
	mov	w1, #1                          // =0x1
	adrp	x18, .LCPI1_8
	cmp	x14, #1
	mov	w3, #15                         // =0xf
	mov	x16, v3.d[1]
	ushl	v7.2d, v3.2d, v1.2d
	mov	v20.16b, v3.16b
	mov	v21.16b, v3.16b
	dup	v2.2d, v3.d[1]
	mov	w2, #2                          // =0x2
	dup	v22.2d, v7.d[0]
	dup	v1.2d, v7.d[1]
	eor	v28.16b, v7.16b, v0.16b
	lsl	x12, x16, #1
	eor	x16, x15, x11
	mov	v21.d[0], x15
	mov	v20.d[1], x16
	dup	v0.2d, v3.d[0]
	movi	v3.2d, #0000000000000000
	eor	x13, x12, x11
	stp	q1, q22, [sp, #64]              // 32-byte Folded Spill
	mov	v22.d[0], x12
	lsl	x10, x13, #1
	mov	v16.16b, v1.16b
	and	v17.16b, v17.16b, v21.16b
	stp	q0, q2, [sp, #32]               // 32-byte Folded Spill
	dup	v21.2d, x9
	fmov	d23, x10
	eor	x17, x10, x11
	and	v7.16b, v19.16b, v20.16b
	mov	v16.d[1], x13
	and	v6.16b, v6.16b, v22.16b
	and	v19.16b, v5.16b, v28.16b
	dup	v0.2d, x10
	csel	x11, x11, xzr, eq
	cmp	x14, #2
	mov	v23.d[1], x17
	dup	v22.2d, v24.d[1]
	movi	v5.2d, #0000000000000000
	eor	v17.16b, v17.16b, v6.16b
	dup	v30.2d, x17
	mov	x10, #-2                        // =0xfffffffffffffffe
	and	v16.16b, v4.16b, v16.16b
	str	q0, [sp, #16]                   // 16-byte Folded Spill
	dup	v0.2d, x1
	mov	x1, v24.d[1]
	mov	w17, #11                        // =0xb
	and	v18.16b, v18.16b, v23.16b
	dup	v23.2d, v24.d[0]
	eor	v25.16b, v16.16b, v19.16b
	ldr	q16, [x18, :lo12:.LCPI1_8]
	mov	w18, #3                         // =0x3
	dup	v20.2d, x18
	fmov	x18, d24
	dup	v24.2d, x15
	eor	v18.16b, v7.16b, v18.16b
	csel	x1, x1, xzr, eq
	cmp	x14, #4
	ext	v27.16b, v25.16b, v25.16b, #8
	dup	v19.2d, x2
	mov	w2, #64                         // =0x40
	csel	x14, x18, xzr, eq
	mov	w18, #12                        // =0xc
	str	q0, [sp]                        // 16-byte Folded Spill
	eor	v26.16b, v17.16b, v18.16b
	eor	x11, x11, x14
	dup	v17.2d, x3
	mov	w3, #4                          // =0x4
	eor	v27.8b, v25.8b, v27.8b
	dup	v25.2d, x16
	dup	v31.2d, x3
	ext	v29.16b, v26.16b, v26.16b, #8
	mov	w16, #10                        // =0xa
	mov	w3, #13                         // =0xd
	fmov	x14, d27
	dup	v27.2d, v28.d[0]
	dup	v28.2d, v28.d[1]
	eor	v26.8b, v26.8b, v29.8b
	dup	v29.2d, x13
	mov	w13, #7                         // =0x7
	eor	x11, x11, x14
	mov	w14, #8                         // =0x8
	fmov	x15, d26
	dup	v26.2d, x12
	eor	x12, x15, x1
	mov	w15, #9                         // =0x9
	mov	w1, #14                         // =0xe
	eor	x11, x12, x11
	mov	w12, #6                         // =0x6
	mov	v5.d[0], x11
	mov	w11, #5                         // =0x5
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	neg	v8.2d, v16.2d
	ldr	q1, [sp]                        // 16-byte Folded Reload
	dup	v10.2d, x11
	dup	v11.2d, x12
	ldr	q18, [sp, #96]                  // 16-byte Folded Reload
	dup	v13.2d, x15
	dup	v12.2d, x13
	dup	v14.2d, x16
	add	x10, x10, #2
	ushl	v8.2d, v21.2d, v8.2d
	dup	v15.2d, x18
	cmp	x10, #14
	dup	v0.2d, x3
	and	v9.16b, v8.16b, v17.16b
	dup	v8.2d, x14
	cmeq	v1.2d, v9.2d, v1.2d
	cmeq	v4.2d, v9.2d, v20.2d
	cmeq	v2.2d, v9.2d, v19.2d
	cmeq	v6.2d, v9.2d, v31.2d
	cmeq	v10.2d, v9.2d, v10.2d
	cmeq	v11.2d, v9.2d, v11.2d
	cmeq	v7.2d, v9.2d, v8.2d
	cmeq	v13.2d, v9.2d, v13.2d
	cmeq	v12.2d, v9.2d, v12.2d
	and	v1.16b, v1.16b, v18.16b
	ldr	q18, [sp, #48]                  // 16-byte Folded Reload
	and	v2.16b, v2.16b, v22.16b
	and	v6.16b, v6.16b, v23.16b
	cmeq	v14.2d, v9.2d, v14.2d
	and	v11.16b, v11.16b, v26.16b
	and	v4.16b, v4.16b, v18.16b
	ldr	q18, [sp, #32]                  // 16-byte Folded Reload
	and	v7.16b, v7.16b, v24.16b
	and	v13.16b, v13.16b, v25.16b
	cmeq	v15.2d, v9.2d, v15.2d
	cmeq	v0.2d, v9.2d, v0.2d
	and	v10.16b, v10.16b, v18.16b
	ldr	q18, [sp, #80]                  // 16-byte Folded Reload
	eor	v1.16b, v2.16b, v1.16b
	eor	v2.16b, v4.16b, v6.16b
	dup	v4.2d, x17
	dup	v6.2d, x1
	eor	v7.16b, v7.16b, v13.16b
	and	v0.16b, v0.16b, v28.16b
	eor	v10.16b, v10.16b, v11.16b
	and	v11.16b, v12.16b, v29.16b
	and	v12.16b, v14.16b, v18.16b
	ldr	q18, [sp, #64]                  // 16-byte Folded Reload
	cmeq	v4.2d, v9.2d, v4.2d
	cmeq	v6.2d, v9.2d, v6.2d
	eor	v1.16b, v1.16b, v2.16b
	cmeq	v9.2d, v9.2d, v17.2d
	and	v13.16b, v15.16b, v18.16b
	ldr	q18, [sp, #16]                  // 16-byte Folded Reload
	eor	v2.16b, v10.16b, v11.16b
	eor	v7.16b, v7.16b, v12.16b
	and	v4.16b, v4.16b, v27.16b
	mov	v10.16b, v3.16b
	and	v6.16b, v6.16b, v18.16b
	eor	v0.16b, v13.16b, v0.16b
	eor	v1.16b, v1.16b, v2.16b
	eor	v2.16b, v7.16b, v4.16b
	and	v4.16b, v9.16b, v30.16b
	mov	v9.16b, v5.16b
	eor	v0.16b, v0.16b, v6.16b
	eor	v1.16b, v1.16b, v2.16b
	dup	v2.2d, x2
	eor	v0.16b, v0.16b, v4.16b
	eor	v0.16b, v1.16b, v0.16b
	sub	v1.2d, v16.2d, v2.2d
	ushl	v2.2d, v0.2d, v16.2d
	ushl	v0.2d, v0.2d, v1.2d
	add	v16.2d, v16.2d, v8.2d
	eor	v5.16b, v2.16b, v5.16b
	eor	v3.16b, v0.16b, v3.16b
	b.ne	.LBB1_2
// %bb.3:
	dup	v0.2d, x10
	adrp	x10, .LCPI1_9
	sbfx	x11, x8, #61, #1
	ldr	q1, [x10, :lo12:.LCPI1_9]
	mov	w10, #15                        // =0xf
	sbfx	x12, x8, #62, #1
	and	x14, x11, x9, lsl #61
	and	x11, x11, x9, lsr #3
	orr	v0.16b, v0.16b, v1.16b
	dup	v1.2d, x10
	sbfx	x10, x8, #60, #1
	asr	x8, x8, #63
	and	x15, x12, x9, lsl #62
	and	x13, x10, x9, lsl #60
	and	x10, x10, x9, lsr #4
	cmhi	v0.2d, v1.2d, v0.2d
	and	x16, x8, x9, lsl #63
	and	x8, x8, x9, lsr #1
	and	x9, x12, x9, lsr #2
	eor	x13, x13, x15
	eor	x8, x11, x8
	eor	x12, x14, x16
	mov	v1.16b, v0.16b
	bsl	v0.16b, v3.16b, v10.16b
	eor	x9, x10, x9
	eor	x8, x8, x9
	eor	x10, x12, x13
	bsl	v1.16b, v5.16b, v9.16b
	ext	v3.16b, v0.16b, v0.16b, #8
	ext	v2.16b, v1.16b, v1.16b, #8
	eor	v0.8b, v0.8b, v3.8b
	eor	v1.8b, v1.8b, v2.8b
	fmov	x9, d0
	fmov	x11, d1
	eor	x8, x8, x9
	eor	x10, x10, x11
	stp	x10, x8, [x0]
	b	.LBB1_42
.LBB1_4:
	add	x8, x3, #1
	mov	x20, x4
	mov	x22, x3
	lsr	x21, x8, #1
	str	x8, [sp, #64]                   // 8-byte Folded Spill
	and	x8, x8, #0x3fe
	lsr	x25, x3, #1
	mov	x1, x27
	mov	x2, x28
	lsl	x26, x21, #3
	add	x23, x4, x21, lsl #5
	mov	x3, x21
	str	x8, [sp, #96]                   // 8-byte Folded Spill
	add	x19, x0, x8, lsl #3
	add	x24, x4, x26
	mov	x4, x23
	str	x0, [sp, #80]                   // 8-byte Folded Spill
	bl	karatsuba
	add	x1, x27, x26
	add	x2, x28, x26
	mov	x0, x19
	mov	x3, x25
	mov	x4, x23
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	bl	karatsuba
	cmp	x22, #32
	b.hs	.LBB1_12
// %bb.5:
	mov	x8, xzr
.LBB1_6:
	lsl	x15, x8, #3
	add	x10, x8, x21
	mov	x9, xzr
	lsl	x14, x10, #3
	sub	x8, x25, x8
	add	x12, x15, x21, lsl #3
	add	x10, x28, x15
	add	x11, x20, x15
	add	x13, x28, x14
	add	x14, x27, x14
	add	x15, x27, x15
	add	x12, x20, x12
.LBB1_7:                                // =>This Inner Loop Header: Depth=1
	ldr	x16, [x15, x9, lsl #3]
	ldr	x17, [x14, x9, lsl #3]
	eor	x16, x17, x16
	str	x16, [x11, x9, lsl #3]
	ldr	x16, [x10, x9, lsl #3]
	ldr	x17, [x13, x9, lsl #3]
	eor	x16, x17, x16
	str	x16, [x12, x9, lsl #3]
	add	x9, x9, #1
	cmp	x8, x9
	b.ne	.LBB1_7
.LBB1_8:
	add	x26, x24, x21, lsl #3
	cmp	x25, x21
	b.hs	.LBB1_10
// %bb.9:
	ldr	x8, [x27, x25, lsl #3]
	str	x8, [x20, x25, lsl #3]
	ldr	x8, [x28, x25, lsl #3]
	str	x8, [x24, x25, lsl #3]
.LBB1_10:
	mov	x0, x26
	mov	x1, x20
	mov	x2, x24
	mov	x3, x21
	mov	x4, x23
	bl	karatsuba
	cmp	x22, #5
	b.hs	.LBB1_22
// %bb.11:
	ldr	x14, [sp, #96]                  // 8-byte Folded Reload
	ldr	x15, [sp, #80]                  // 8-byte Folded Reload
	mov	x8, xzr
	b	.LBB1_28
.LBB1_12:
	sub	x9, x20, x27
	mov	x8, xzr
	cmp	x9, #16
	b.lo	.LBB1_6
// %bb.13:
	sub	x9, x9, x26
	cmp	x9, #16
	b.lo	.LBB1_6
// %bb.14:
	sub	x9, x28, x20
	cmp	x9, #16
	b.lo	.LBB1_6
// %bb.15:
	add	x9, x26, x28
	sub	x9, x9, x20
	cmp	x9, #16
	b.lo	.LBB1_6
// %bb.16:
	add	x9, x26, x20
	sub	x10, x9, x27
	cmp	x10, #16
	b.lo	.LBB1_6
// %bb.17:
	sub	x9, x9, x28
	cmp	x9, #16
	b.lo	.LBB1_6
// %bb.18:
	sub	x9, x20, x28
	cmp	x9, #16
	b.lo	.LBB1_6
// %bb.19:
	and	x8, x25, #0xfe
	mov	x9, x27
	mov	x10, x28
	mov	x11, x20
	mov	x12, x8
.LBB1_20:                               // =>This Inner Loop Header: Depth=1
	ldr	q0, [x9]
	ldr	q1, [x9, x26]
	subs	x12, x12, #2
	add	x9, x9, #16
	eor	v0.16b, v1.16b, v0.16b
	str	q0, [x11]
	ldr	q0, [x10]
	ldr	q1, [x10, x26]
	add	x10, x10, #16
	eor	v0.16b, v1.16b, v0.16b
	str	q0, [x11, x26]
	add	x11, x11, #16
	b.ne	.LBB1_20
// %bb.21:
	cmp	x25, x8
	b.ne	.LBB1_6
	b	.LBB1_8
.LBB1_22:
	ldr	x15, [sp, #80]                  // 8-byte Folded Reload
	ldr	x14, [sp, #96]                  // 8-byte Folded Reload
	add	x8, x15, x21, lsl #4
	cmp	x26, x8
	b.hs	.LBB1_25
// %bb.23:
	cmp	x15, x23
	b.hs	.LBB1_25
// %bb.24:
	mov	x8, xzr
	b	.LBB1_28
.LBB1_25:
	ldr	x8, [sp, #64]                   // 8-byte Folded Reload
	add	x10, x20, x21, lsl #4
	add	x9, x15, #16
	and	x8, x8, #0x3fc
	add	x10, x10, #16
	mov	x11, x8
.LBB1_26:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x9, #-16]
	subs	x11, x11, #4
	ldp	q1, q2, [x10, #-16]
	add	x9, x9, #32
	eor	v0.16b, v0.16b, v1.16b
	eor	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x10, #-16]
	add	x10, x10, #32
	b.ne	.LBB1_26
// %bb.27:
	cmp	x14, x8
	b.eq	.LBB1_30
.LBB1_28:
	lsl	x9, x8, #3
	sub	x8, x8, x14
	add	x10, x9, x21, lsl #4
	add	x9, x15, x9
	add	x10, x20, x10
.LBB1_29:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	ldr	x12, [x9], #8
	adds	x8, x8, #1
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.lo	.LBB1_29
.LBB1_30:
	lsl	x9, x21, #4
	cmp	x22, #8
	and	x8, x22, #0x1fe
	b.lo	.LBB1_33
// %bb.31:
	add	x10, x25, x21
	lsl	x10, x10, #4
	add	x11, x15, x10
	cmp	x26, x11
	b.hs	.LBB1_43
// %bb.32:
	ldr	x11, [sp, #48]                  // 8-byte Folded Reload
	add	x10, x20, x10
	cmp	x11, x10
	b.hs	.LBB1_43
.LBB1_33:
	mov	x10, xzr
.LBB1_34:
	add	x11, x9, x10, lsl #3
	sub	x8, x10, x8
	add	x9, x15, x11
	add	x10, x20, x11
.LBB1_35:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	ldr	x12, [x9], #8
	adds	x8, x8, #1
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.lo	.LBB1_35
.LBB1_36:
	cmp	x22, #5
	b.lo	.LBB1_39
// %bb.37:
	add	x10, x15, x21, lsl #3
	cmp	x10, x23
	b.hs	.LBB1_46
// %bb.38:
	mov	w8, #24                         // =0x18
	madd	x8, x21, x8, x15
	cmp	x26, x8
	b.hs	.LBB1_46
.LBB1_39:
	mov	x8, xzr
.LBB1_40:
	lsl	x9, x8, #3
	sub	x8, x8, x14
	add	x10, x9, x21, lsl #4
	add	x11, x9, x21, lsl #3
	add	x9, x20, x10
	add	x10, x15, x11
.LBB1_41:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	ldr	x12, [x9], #8
	adds	x8, x8, #1
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.lo	.LBB1_41
.LBB1_42:
	.cfi_def_cfa wsp, 288
	ldp	x20, x19, [sp, #272]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #192]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #176]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #160]            // 16-byte Folded Reload
	ldp	d13, d12, [sp, #144]            // 16-byte Folded Reload
	ldp	d15, d14, [sp, #128]            // 16-byte Folded Reload
	add	sp, sp, #288
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w27
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	.cfi_restore b12
	.cfi_restore b13
	.cfi_restore b14
	.cfi_restore b15
	ret
.LBB1_43:
	.cfi_restore_state
	and	x10, x22, #0x1fc
	add	x12, x9, #16
	add	x11, x15, x12
	add	x12, x20, x12
	mov	x13, x10
.LBB1_44:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x11, #-16]
	subs	x13, x13, #4
	ldp	q1, q2, [x12, #-16]
	add	x11, x11, #32
	eor	v0.16b, v0.16b, v1.16b
	eor	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x12, #-16]
	add	x12, x12, #32
	b.ne	.LBB1_44
// %bb.45:
	cmp	x8, x10
	b.eq	.LBB1_36
	b	.LBB1_34
.LBB1_46:
	ldr	x8, [sp, #64]                   // 8-byte Folded Reload
	add	x9, x20, x21, lsl #4
	add	x10, x10, #16
	and	x8, x8, #0x3fc
	add	x9, x9, #16
	mov	x11, x8
.LBB1_47:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x9, #-16]
	subs	x11, x11, #4
	ldp	q1, q2, [x10, #-16]
	add	x9, x9, #32
	eor	v0.16b, v0.16b, v1.16b
	eor	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x10, #-16]
	add	x10, x10, #32
	b.ne	.LBB1_47
// %bb.48:
	cmp	x14, x8
	b.eq	.LBB1_42
	b	.LBB1_40
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        // -- End function
	.ident	"Debian clang version 21.1.8 (++20251221032947+2078da43e25a-1~exp1~20251221153113.67)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
