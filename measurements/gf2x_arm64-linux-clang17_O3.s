	.text
	.file	"gf2x.c"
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
	add	x4, x4, #336
	mov	x1, x21
	mov	x2, x20
	mov	w3, #277                        // =0x115
	bl	karatsuba
	add	x9, x22, #2208
	mov	x8, xzr
	ld1r	{ v0.2d }, [x9]
	add	x9, x19, #16
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	add	x10, x22, x8
	add	x11, x10, #2216
	add	x12, x10, #2232
	mov	v2.16b, v0.16b
	ldp	q4, q5, [x10]
	add	x10, x9, x8
	add	x8, x8, #32
	cmp	x8, #2208
	ldr	q1, [x11]
	ldr	q0, [x12]
	ext	v2.16b, v2.16b, v1.16b, #8
	shl	v3.2d, v1.2d, #59
	ext	v1.16b, v1.16b, v0.16b, #8
	eor	v3.16b, v4.16b, v3.16b
	shl	v4.2d, v0.2d, #59
	ushr	v2.2d, v2.2d, #5
	ushr	v1.2d, v1.2d, #5
	eor	v4.16b, v5.16b, v4.16b
	eor	v2.16b, v3.16b, v2.16b
	eor	v1.16b, v4.16b, v1.16b
	stp	q2, q1, [x10, #-16]
	b.ne	.LBB0_1
// %bb.2:
	mov	x8, v0.d[1]
	ldr	w9, [sp, #2208]
	eor	w8, w9, w8, lsr #5
	and	x8, x8, #0x1f
	str	x8, [x19, #2208]
	add	sp, sp, #5, lsl #12             // =20480
	add	sp, sp, #1680
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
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
	.xword	4                               // 0x4
	.xword	8                               // 0x8
.LCPI1_1:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.text
	.p2align	2
	.type	karatsuba,@function
karatsuba:                              // @karatsuba
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #240
	.cfi_def_cfa_offset 240
	stp	d15, d14, [sp, #80]             // 16-byte Folded Spill
	stp	d13, d12, [sp, #96]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #112]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #128]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #160]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #176]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #192]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #208]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #224]            // 16-byte Folded Spill
	add	x29, sp, #144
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
	mov	x27, x4
	mov	x20, x3
	str	x0, [sp, #64]                   // 8-byte Folded Spill
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x0, [sp, #64]                   // 8-byte Folded Reload
	cmp	x20, #1
	b.eq	.LBB1_9
// %bb.2:                               //   in Loop: Header=BB1_1 Depth=1
	add	x8, x20, #1
	mov	x10, x20
	lsr	x20, x8, #1
	and	x28, x8, #0xfffffffffffffffe
	lsl	x26, x20, #3
	mov	x9, x27
	add	x8, x27, x26
	add	x27, x27, x20, lsl #5
	mov	x3, x20
	mov	x4, x27
	lsr	x25, x10, #1
	add	x24, x0, x28, lsl #3
	stp	x2, x8, [sp, #8]                // 16-byte Folded Spill
	add	x8, x8, x26
	add	x23, x1, x26
	str	x10, [sp, #48]                  // 8-byte Folded Spill
	str	x9, [sp, #32]                   // 8-byte Folded Spill
	add	x22, x2, x26
	str	x8, [sp, #64]                   // 8-byte Folded Spill
	mov	x21, x1
	mov	x19, x0
	bl	karatsuba
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	mov	x3, x25
	mov	x4, x27
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldr	x22, [sp, #48]                  // 8-byte Folded Reload
	bl	karatsuba
	ldr	x2, [sp, #16]                   // 8-byte Folded Reload
	mov	x1, x23
	cbz	x22, .LBB1_1
// %bb.3:
	mov	x3, x25
	mov	x1, x21
	ldr	x21, [sp, #8]                   // 8-byte Folded Reload
	mov	x25, x26
	mov	x26, x22
	mov	x8, xzr
	cmp	x22, #64
	b.hs	.LBB1_12
// %bb.4:
	mov	x0, x21
.LBB1_5:
	add	x11, x26, #1
	lsl	x15, x8, #3
	lsr	x12, x11, #1
	add	x11, x23, x15
	add	x13, x8, x12
	mov	x9, xzr
	lsl	x14, x13, #3
	sub	x10, x3, x8
	add	x8, x0, x15
	add	x12, x11, x12, lsl #3
	add	x13, x0, x14
	add	x14, x1, x14
	add	x15, x1, x15
.LBB1_6:                                // =>This Inner Loop Header: Depth=1
	lsl	x16, x9, #3
	add	x9, x9, #1
	cmp	x10, x9
	ldr	x17, [x15, x16]
	ldr	x18, [x14, x16]
	eor	x17, x18, x17
	str	x17, [x11, x16]
	ldr	x17, [x8, x16]
	ldr	x18, [x13, x16]
	eor	x17, x18, x17
	str	x17, [x12, x16]
	b.ne	.LBB1_6
.LBB1_7:
	cmp	x3, x20
	b.hs	.LBB1_32
// %bb.8:
	lsl	x8, x3, #3
	mov	x3, x20
	mov	x4, x27
	ldr	x9, [x1, x8]
	mov	x1, x23
	str	x9, [x23, x8]
	ldr	x9, [x0, x8]
	ldr	x0, [sp, #64]                   // 8-byte Folded Reload
	str	x9, [x2, x8]
	bl	karatsuba
	b	.LBB1_33
.LBB1_9:
	ldr	x9, [x2]
	ldr	x8, [x1]
	movi	v1.2d, #0000000000000000
	and	x10, x9, #0xfffffffffffffff
	and	x12, x8, #0xf
	lsl	x11, x10, #1
	cmp	x12, #2
	lsl	x13, x10, #2
	csel	x15, x11, xzr, eq
	cmp	x12, #1
	csel	x17, x10, xzr, eq
	cmp	x12, #4
	lsl	x14, x10, #3
	csel	x18, x13, xzr, eq
	cmp	x12, #8
	eor	x16, x11, x10
	eor	x15, x15, x17
	csel	x17, x14, xzr, eq
	cmp	x12, #3
	eor	x21, x13, x10
	csel	x1, x16, xzr, eq
	cmp	x12, #5
	eor	x17, x18, x17
	csel	x18, x21, xzr, eq
	eor	x2, x14, x10
	cmp	x12, #9
	eor	x15, x15, x17
	csel	x17, x2, xzr, eq
	lsl	x3, x16, #1
	cmp	x12, #6
	eor	x18, x1, x18
	csel	x1, x3, xzr, eq
	lsl	x4, x21, #1
	cmp	x12, #10
	eor	x15, x15, x18
	csel	x18, x4, xzr, eq
	lsl	x5, x16, #2
	cmp	x12, #12
	eor	x17, x17, x1
	csel	x1, x5, xzr, eq
	eor	x6, x3, x10
	cmp	x12, #7
	eor	x15, x15, x17
	csel	x17, x6, xzr, eq
	eor	x7, x4, x10
	cmp	x12, #11
	eor	x18, x18, x1
	csel	x1, x7, xzr, eq
	eor	x19, x5, x10
	cmp	x12, #13
	eor	x17, x18, x17
	csel	x18, x19, xzr, eq
	lsl	x20, x6, #1
	cmp	x12, #14
	eor	x18, x1, x18
	csel	x1, x20, xzr, eq
	eor	x15, x15, x17
	eor	x17, x18, x1
	eor	x18, x20, x10
	cmp	x12, #15
	eor	x12, x15, x17
	csel	x15, x18, xzr, eq
	eor	x12, x12, x15
	dup	v3.2d, x8
	dup	v0.2d, x10
	dup	v6.2d, x13
	dup	v18.2d, x14
	mov	w13, #2                         // =0x2
	mov	v1.d[0], x12
	stp	q0, q3, [sp, #48]               // 32-byte Folded Spill
	dup	v3.2d, x11
	mov	w11, #15                        // =0xf
	mov	w12, #1                         // =0x1
	mov	w14, #3                         // =0x3
	dup	v0.2d, x16
	mov	w15, #8                         // =0x8
	mov	w16, #9                         // =0x9
	adrp	x10, .LCPI1_0
	dup	v27.2d, x11
	dup	v28.2d, x12
	dup	v29.2d, x13
	dup	v30.2d, x14
	mov	w11, #4                         // =0x4
	mov	w12, #5                         // =0x5
	mov	w13, #6                         // =0x6
	mov	w14, #7                         // =0x7
	dup	v11.2d, x15
	dup	v12.2d, x16
	mov	w15, #10                        // =0xa
	mov	w16, #11                        // =0xb
	movi	v2.2d, #0000000000000000
	ldr	q26, [x10, :lo12:.LCPI1_0]
	mov	x10, #-2                        // =0xfffffffffffffffe
	dup	v31.2d, x11
	dup	v8.2d, x12
	dup	v9.2d, x13
	dup	v10.2d, x14
	mov	w11, #12                        // =0xc
	mov	w12, #13                        // =0xd
	mov	w13, #14                        // =0xe
	mov	w14, #64                        // =0x40
	dup	v7.2d, x21
	dup	v16.2d, x3
	dup	v17.2d, x6
	dup	v19.2d, x2
	dup	v20.2d, x4
	dup	v21.2d, x7
	dup	v22.2d, x5
	dup	v23.2d, x19
	dup	v24.2d, x20
	dup	v25.2d, x18
	dup	v13.2d, x15
	dup	v14.2d, x16
	stp	q0, q3, [sp, #16]               // 32-byte Folded Spill
.LBB1_10:                               // =>This Inner Loop Header: Depth=1
	ldp	q5, q3, [sp, #48]               // 32-byte Folded Reload
	neg	v0.2d, v26.2d
	add	x10, x10, #2
	cmp	x10, #14
	ushl	v0.2d, v3.2d, v0.2d
	and	v0.16b, v0.16b, v27.16b
	cmeq	v15.2d, v0.2d, v28.2d
	cmeq	v3.2d, v0.2d, v29.2d
	and	v15.16b, v5.16b, v15.16b
	ldr	q5, [sp, #32]                   // 16-byte Folded Reload
	cmeq	v4.2d, v0.2d, v30.2d
	and	v3.16b, v5.16b, v3.16b
	ldr	q5, [sp, #16]                   // 16-byte Folded Reload
	eor	v3.16b, v3.16b, v15.16b
	cmeq	v15.2d, v0.2d, v31.2d
	and	v4.16b, v5.16b, v4.16b
	and	v15.16b, v6.16b, v15.16b
	eor	v4.16b, v4.16b, v15.16b
	eor	v3.16b, v3.16b, v4.16b
	cmeq	v4.2d, v0.2d, v8.2d
	cmeq	v15.2d, v0.2d, v9.2d
	cmeq	v5.2d, v0.2d, v10.2d
	and	v4.16b, v7.16b, v4.16b
	and	v15.16b, v16.16b, v15.16b
	eor	v4.16b, v4.16b, v15.16b
	and	v5.16b, v17.16b, v5.16b
	eor	v4.16b, v4.16b, v5.16b
	eor	v3.16b, v3.16b, v4.16b
	cmeq	v4.2d, v0.2d, v11.2d
	cmeq	v5.2d, v0.2d, v12.2d
	cmeq	v15.2d, v0.2d, v13.2d
	and	v4.16b, v18.16b, v4.16b
	and	v5.16b, v19.16b, v5.16b
	eor	v4.16b, v4.16b, v5.16b
	and	v5.16b, v20.16b, v15.16b
	cmeq	v15.2d, v0.2d, v14.2d
	eor	v4.16b, v4.16b, v5.16b
	and	v5.16b, v21.16b, v15.16b
	eor	v4.16b, v4.16b, v5.16b
	eor	v3.16b, v3.16b, v4.16b
	dup	v4.2d, x11
	dup	v5.2d, x12
	dup	v15.2d, x13
	cmeq	v4.2d, v0.2d, v4.2d
	cmeq	v5.2d, v0.2d, v5.2d
	cmeq	v15.2d, v0.2d, v15.2d
	and	v4.16b, v22.16b, v4.16b
	and	v5.16b, v23.16b, v5.16b
	cmeq	v0.2d, v0.2d, v27.2d
	eor	v4.16b, v4.16b, v5.16b
	and	v5.16b, v24.16b, v15.16b
	mov	v15.16b, v1.16b
	dup	v1.2d, x14
	eor	v4.16b, v4.16b, v5.16b
	and	v0.16b, v25.16b, v0.16b
	eor	v0.16b, v4.16b, v0.16b
	sub	v1.2d, v26.2d, v1.2d
	eor	v0.16b, v3.16b, v0.16b
	ushl	v3.2d, v0.2d, v26.2d
	ushl	v4.2d, v0.2d, v1.2d
	add	v26.2d, v26.2d, v11.2d
	mov	v0.16b, v2.16b
	eor	v1.16b, v3.16b, v15.16b
	eor	v2.16b, v4.16b, v2.16b
	b.ne	.LBB1_10
// %bb.11:
	adrp	x11, .LCPI1_1
	dup	v3.2d, x10
	mov	w10, #15                        // =0xf
	sbfx	x12, x9, #60, #1
	sbfx	x13, x9, #62, #1
	and	x14, x12, x8, lsl #60
	ldr	q4, [x11, :lo12:.LCPI1_1]
	sbfx	x11, x9, #61, #1
	asr	x9, x9, #63
	and	x15, x13, x8, lsl #62
	and	x13, x13, x8, lsr #2
	and	x16, x9, x8, lsl #63
	orr	v3.16b, v3.16b, v4.16b
	dup	v4.2d, x10
	and	x10, x12, x8, lsr #4
	and	x12, x11, x8, lsl #61
	cmhi	v3.2d, v4.2d, v3.2d
	and	x11, x11, x8, lsr #3
	and	x8, x9, x8, lsr #1
	eor	x10, x10, x13
	bif	v1.16b, v15.16b, v3.16b
	eor	x8, x11, x8
	bit	v0.16b, v2.16b, v3.16b
	eor	x8, x8, x10
	eor	x9, x12, x16
	eor	x12, x14, x15
	eor	x9, x9, x12
	ext	v2.16b, v1.16b, v1.16b, #8
	ext	v3.16b, v0.16b, v0.16b, #8
	eor	v1.8b, v1.8b, v2.8b
	eor	v0.8b, v0.8b, v3.8b
	fmov	x10, d1
	fmov	x11, d0
	eor	x9, x9, x10
	eor	x8, x8, x11
	stp	x9, x8, [x0]
	b	.LBB1_59
.LBB1_12:
	add	x12, x25, x23
	add	x13, x25, x1
	sub	x9, x12, x13
	mov	x0, x21
	cmp	x9, #16
	b.lo	.LBB1_5
// %bb.13:
	sub	x11, x12, x1
	cmp	x11, #16
	b.lo	.LBB1_5
// %bb.14:
	add	x14, x25, x0
	sub	x10, x12, x14
	cmp	x10, #16
	b.lo	.LBB1_5
// %bb.15:
	sub	x12, x12, x0
	cmp	x12, #16
	b.lo	.LBB1_5
// %bb.16:
	sub	x13, x23, x13
	cmp	x13, #16
	b.lo	.LBB1_5
// %bb.17:
	sub	x15, x23, x1
	cmp	x15, #16
	b.lo	.LBB1_5
// %bb.18:
	sub	x14, x14, x23
	cmp	x14, #16
	b.lo	.LBB1_5
// %bb.19:
	sub	x16, x0, x23
	cmp	x16, #16
	b.lo	.LBB1_5
// %bb.20:
	cmp	x25, #16
	b.lo	.LBB1_5
// %bb.21:
	cmp	x15, #16
	b.lo	.LBB1_5
// %bb.22:
	cmp	x13, #16
	b.lo	.LBB1_5
// %bb.23:
	cmp	x16, #16
	b.lo	.LBB1_5
// %bb.24:
	cmp	x14, #16
	b.lo	.LBB1_5
// %bb.25:
	cmp	x11, #16
	b.lo	.LBB1_5
// %bb.26:
	cmp	x9, #16
	b.lo	.LBB1_5
// %bb.27:
	cmp	x12, #16
	b.lo	.LBB1_5
// %bb.28:
	cmp	x10, #16
	b.lo	.LBB1_5
// %bb.29:
	and	x8, x3, #0x7ffffffffffffffe
	mov	x9, x23
	mov	x10, x8
	mov	x11, x0
	mov	x12, x1
.LBB1_30:                               // =>This Inner Loop Header: Depth=1
	ldr	q0, [x12, x25]
	subs	x10, x10, #2
	ldr	q1, [x12], #16
	eor	v0.16b, v0.16b, v1.16b
	str	q0, [x9]
	ldr	q0, [x11, x25]
	ldr	q1, [x11], #16
	eor	v0.16b, v0.16b, v1.16b
	str	q0, [x9, x25]
	add	x9, x9, #16
	b.ne	.LBB1_30
// %bb.31:
	cmp	x3, x8
	b.ne	.LBB1_5
	b	.LBB1_7
.LBB1_32:
	ldr	x0, [sp, #64]                   // 8-byte Folded Reload
	mov	x1, x23
	mov	x3, x20
	mov	x4, x27
	bl	karatsuba
	cbz	x26, .LBB1_59
.LBB1_33:
	cmp	x28, #1
	lsl	x8, x26, #3
	csinc	x9, x28, xzr, hi
	cmp	x9, #8
	b.lo	.LBB1_36
// %bb.34:
	ldr	x12, [sp, #64]                  // 8-byte Folded Reload
	lsl	x10, x9, #3
	add	x11, x19, x10
	cmp	x12, x11
	b.hs	.LBB1_47
// %bb.35:
	add	x10, x10, x20, lsl #4
	add	x10, x23, x10
	cmp	x10, x19
	b.ls	.LBB1_47
.LBB1_36:
	mov	x10, xzr
.LBB1_37:
	sub	x9, x9, x10
	lsl	x10, x10, #3
	add	x11, x8, #8
	add	x12, x23, x10
	and	x11, x11, #0xfffffffffffffff0
	add	x10, x19, x10
	add	x11, x12, x11
.LBB1_38:                               // =>This Inner Loop Header: Depth=1
	ldr	x12, [x11]
	subs	x9, x9, #1
	ldr	x13, [x10], #8
	eor	x12, x13, x12
	str	x12, [x11], #8
	b.ne	.LBB1_38
.LBB1_39:
	cbz	x26, .LBB1_46
// %bb.40:
	ands	x9, x26, #0xfffffffffffffffe
	csinc	x9, x9, xzr, ne
	cmp	x9, #8
	b.lo	.LBB1_43
// %bb.41:
	lsl	x10, x20, #4
	ldr	x12, [sp, #64]                  // 8-byte Folded Reload
	add	x10, x10, x9, lsl #3
	add	x11, x19, x10
	cmp	x12, x11
	b.hs	.LBB1_50
// %bb.42:
	add	x10, x23, x10
	cmp	x24, x10
	b.hs	.LBB1_50
.LBB1_43:
	mov	x10, xzr
.LBB1_44:
	sub	x9, x9, x10
	lsl	x10, x10, #3
	add	x8, x8, #8
	add	x11, x19, x10
	and	x12, x8, #0xfffffffffffffff0
	add	x10, x23, x10
	add	x8, x11, x12
	add	x10, x10, x12
.LBB1_45:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	subs	x9, x9, #1
	ldr	x12, [x8], #8
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.ne	.LBB1_45
	b	.LBB1_53
.LBB1_46:
	mov	x28, xzr
	b	.LBB1_53
.LBB1_47:
	add	x11, x8, #8
	and	x10, x9, #0xfffffffffffffffc
	and	x11, x11, #0xfffffffffffffff0
	add	x12, x19, #16
	add	x11, x23, x11
	mov	x13, x10
	add	x11, x11, #16
.LBB1_48:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x11, #-16]
	subs	x13, x13, #4
	ldp	q2, q3, [x12, #-16]
	add	x12, x12, #32
	eor	v0.16b, v2.16b, v0.16b
	eor	v1.16b, v3.16b, v1.16b
	stp	q0, q1, [x11, #-16]
	add	x11, x11, #32
	b.ne	.LBB1_48
// %bb.49:
	cmp	x9, x10
	b.eq	.LBB1_39
	b	.LBB1_37
.LBB1_50:
	add	x11, x8, #8
	and	x10, x9, #0xfffffffffffffffc
	and	x11, x11, #0xfffffffffffffff0
	add	x12, x23, x11
	add	x13, x19, x11
	add	x11, x12, #16
	add	x12, x13, #16
	mov	x13, x10
.LBB1_51:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x11, #-16]
	subs	x13, x13, #4
	ldp	q2, q3, [x12, #-16]
	add	x12, x12, #32
	eor	v0.16b, v2.16b, v0.16b
	eor	v1.16b, v3.16b, v1.16b
	stp	q0, q1, [x11, #-16]
	add	x11, x11, #32
	b.ne	.LBB1_51
// %bb.52:
	cmp	x9, x10
	b.ne	.LBB1_44
.LBB1_53:
	cmp	x28, #1
	csinc	x8, x28, xzr, hi
	cmp	x8, #8
	b.lo	.LBB1_56
// %bb.54:
	lsl	x9, x8, #3
	add	x10, x19, x25
	add	x11, x9, x20, lsl #4
	add	x11, x23, x11
	cmp	x10, x11
	b.hs	.LBB1_60
// %bb.55:
	add	x9, x10, x9
	ldr	x10, [sp, #64]                  // 8-byte Folded Reload
	cmp	x10, x9
	b.hs	.LBB1_60
.LBB1_56:
	mov	x9, xzr
.LBB1_57:
	add	x10, x26, #1
	sub	x8, x8, x9
	lsr	x10, x10, #1
	add	x11, x9, x10
	add	x9, x23, x9, lsl #3
	add	x9, x9, x10, lsl #4
	add	x10, x19, x11, lsl #3
.LBB1_58:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	subs	x8, x8, #1
	ldr	x12, [x9], #8
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.ne	.LBB1_58
.LBB1_59:
	.cfi_def_cfa wsp, 240
	ldp	x20, x19, [sp, #224]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #208]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #192]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #176]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #160]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            // 16-byte Folded Reload
	ldp	d13, d12, [sp, #96]             // 16-byte Folded Reload
	ldp	d15, d14, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #240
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
.LBB1_60:
	.cfi_restore_state
	add	x9, x26, #1
	lsr	x10, x9, #1
	and	x9, x8, #0xfffffffffffffffc
	add	x11, x19, x10, lsl #3
	add	x12, x23, x10, lsl #4
	add	x10, x11, #16
	add	x11, x12, #16
	mov	x12, x9
.LBB1_61:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x10, #-16]
	subs	x12, x12, #4
	ldp	q2, q3, [x11, #-16]
	add	x11, x11, #32
	eor	v0.16b, v2.16b, v0.16b
	eor	v1.16b, v3.16b, v1.16b
	stp	q0, q1, [x10, #-16]
	add	x10, x10, #32
	b.ne	.LBB1_61
// %bb.62:
	cmp	x8, x9
	b.eq	.LBB1_59
	b	.LBB1_57
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        // -- End function
	.ident	"Debian clang version 17.0.6 (++20231208085813+6009708b4367-1~exp1~20231208085906.81)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
