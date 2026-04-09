	.text
	.file	"gf2x.c"
	.globl	PQCLEAN_HQC128_CLEAN_vect_mul   // -- Begin function PQCLEAN_HQC128_CLEAN_vect_mul
	.p2align	2
	.type	PQCLEAN_HQC128_CLEAN_vect_mul,@function
PQCLEAN_HQC128_CLEAN_vect_mul:          // @PQCLEAN_HQC128_CLEAN_vect_mul
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	sub	sp, sp, #5, lsl #12             // =20480
	sub	sp, sp, #1680
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	mov	x19, x0
	add	x0, sp, #1, lsl #12             // =4096
	mov	x20, x2
	mov	x21, x1
	add	x0, x0, #336
	mov	w1, wzr
	mov	w2, #17728
	bl	memset
	mov	x0, sp
	mov	w1, wzr
	mov	w2, #4432
	mov	x22, sp
	bl	memset
	add	x4, sp, #1, lsl #12             // =4096
	mov	x0, sp
	add	x4, x4, #336
	mov	x1, x21
	mov	x2, x20
	mov	w3, #277
	bl	karatsuba
	add	x8, x22, #2208
	ld1r	{ v0.2d }, [x8]
	mov	x8, xzr
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	add	x9, x22, x8
	add	x10, x9, #2216
	add	x11, x9, #2232
	mov	v2.16b, v0.16b
	ldp	q4, q5, [x9]
	add	x9, x19, x8
	add	x8, x8, #32
	cmp	x8, #2208
	ldr	q1, [x10]
	ldr	q0, [x11]
	ext	v2.16b, v2.16b, v1.16b, #8
	ext	v3.16b, v1.16b, v0.16b, #8
	shl	v1.2d, v1.2d, #59
	shl	v6.2d, v0.2d, #59
	ushr	v2.2d, v2.2d, #5
	ushr	v3.2d, v3.2d, #5
	eor	v2.16b, v4.16b, v2.16b
	eor	v3.16b, v5.16b, v3.16b
	eor	v1.16b, v2.16b, v1.16b
	eor	v2.16b, v3.16b, v6.16b
	stp	q1, q2, [x9]
	b.ne	.LBB0_1
// %bb.2:
	mov	x8, v0.d[1]
	ldr	w9, [sp, #2208]
	eor	w8, w9, w8, lsr #5
	and	x8, x8, #0x1f
	str	x8, [x19, #2208]
	add	sp, sp, #5, lsl #12             // =20480
	add	sp, sp, #1680
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	ret
.Lfunc_end0:
	.size	PQCLEAN_HQC128_CLEAN_vect_mul, .Lfunc_end0-PQCLEAN_HQC128_CLEAN_vect_mul
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4                               // -- Begin function karatsuba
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
	stp	d15, d14, [sp, #80]             // 16-byte Folded Spill
	stp	d13, d12, [sp, #96]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #112]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #128]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #144
	stp	x28, x27, [sp, #160]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #176]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #192]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #208]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #224]            // 16-byte Folded Spill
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
	mov	x25, x2
	mov	x26, x1
	cmp	x3, #1
	b.ne	.LBB1_4
// %bb.1:
	ldr	x9, [x25]
	ldr	x8, [x26]
	movi	v0.2d, #0000000000000000
	and	x10, x9, #0xfffffffffffffff
	and	x11, x8, #0xf
	lsl	x12, x10, #1
	cmp	x11, #2
	lsl	x13, x10, #2
	csel	x6, x12, xzr, eq
	cmp	x11, #1
	csel	x19, x10, xzr, eq
	cmp	x11, #4
	lsl	x14, x10, #3
	eor	x6, x6, x19
	csel	x19, x13, xzr, eq
	cmp	x11, #8
	eor	x15, x12, x10
	eor	x6, x6, x19
	csel	x19, x14, xzr, eq
	cmp	x11, #3
	eor	x16, x13, x10
	eor	x6, x6, x19
	csel	x19, x15, xzr, eq
	cmp	x11, #5
	eor	x17, x14, x10
	eor	x6, x6, x19
	csel	x19, x16, xzr, eq
	cmp	x11, #9
	lsl	x18, x15, #1
	eor	x6, x6, x19
	csel	x19, x17, xzr, eq
	cmp	x11, #6
	lsl	x20, x16, #1
	eor	x6, x6, x19
	csel	x19, x18, xzr, eq
	cmp	x11, #10
	lsl	x1, x15, #2
	eor	x6, x6, x19
	csel	x19, x20, xzr, eq
	cmp	x11, #12
	eor	x2, x18, x10
	eor	x6, x6, x19
	csel	x19, x1, xzr, eq
	cmp	x11, #7
	eor	x3, x20, x10
	eor	x6, x6, x19
	csel	x19, x2, xzr, eq
	cmp	x11, #11
	eor	x4, x1, x10
	eor	x6, x6, x19
	csel	x19, x3, xzr, eq
	cmp	x11, #13
	lsl	x5, x2, #1
	eor	x6, x6, x19
	csel	x19, x4, xzr, eq
	cmp	x11, #14
	eor	x7, x5, x10
	eor	x6, x6, x19
	csel	x19, x5, xzr, eq
	cmp	x11, #15
	eor	x11, x6, x19
	csel	x6, x7, xzr, eq
	eor	x11, x11, x6
	dup	v3.2d, x8
	dup	v1.2d, x10
	dup	v6.2d, x13
	dup	v18.2d, x14
	mov	w13, #2
	mov	v0.d[0], x11
	stp	q1, q3, [sp, #48]               // 32-byte Folded Spill
	dup	v1.2d, x12
	mov	w11, #15
	mov	w12, #1
	mov	w14, #3
	dup	v5.2d, x15
	dup	v7.2d, x16
	mov	w15, #8
	mov	w16, #9
	adrp	x10, .LCPI1_0
	dup	v27.2d, x11
	dup	v28.2d, x12
	dup	v29.2d, x13
	dup	v30.2d, x14
	mov	w11, #4
	mov	w12, #5
	mov	w13, #6
	mov	w14, #7
	dup	v11.2d, x15
	dup	v12.2d, x16
	mov	w15, #10
	mov	w16, #11
	ldr	q26, [x10, :lo12:.LCPI1_0]
	movi	v2.2d, #0000000000000000
	mov	x10, #-2
	dup	v31.2d, x11
	mov	w11, #12
	dup	v8.2d, x12
	dup	v9.2d, x13
	dup	v10.2d, x14
	mov	w12, #13
	mov	w13, #14
	mov	w14, #64
	dup	v16.2d, x18
	dup	v17.2d, x2
	dup	v19.2d, x17
	dup	v20.2d, x20
	dup	v21.2d, x3
	dup	v22.2d, x1
	dup	v23.2d, x4
	dup	v24.2d, x5
	dup	v25.2d, x7
	dup	v13.2d, x15
	dup	v14.2d, x16
	str	q1, [sp, #32]                   // 16-byte Folded Spill
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	ldp	q4, q3, [sp, #48]               // 32-byte Folded Reload
	neg	v1.2d, v26.2d
	add	x10, x10, #2
	cmp	x10, #14
	ushl	v1.2d, v3.2d, v1.2d
	and	v1.16b, v1.16b, v27.16b
	cmeq	v15.2d, v1.2d, v28.2d
	cmeq	v3.2d, v1.2d, v29.2d
	and	v15.16b, v4.16b, v15.16b
	ldr	q4, [sp, #32]                   // 16-byte Folded Reload
	and	v3.16b, v4.16b, v3.16b
	cmeq	v4.2d, v1.2d, v30.2d
	eor	v3.16b, v3.16b, v15.16b
	cmeq	v15.2d, v1.2d, v31.2d
	and	v4.16b, v5.16b, v4.16b
	and	v15.16b, v6.16b, v15.16b
	eor	v3.16b, v3.16b, v4.16b
	cmeq	v4.2d, v1.2d, v8.2d
	eor	v3.16b, v3.16b, v15.16b
	cmeq	v15.2d, v1.2d, v9.2d
	and	v4.16b, v7.16b, v4.16b
	and	v15.16b, v16.16b, v15.16b
	eor	v3.16b, v3.16b, v4.16b
	cmeq	v4.2d, v1.2d, v10.2d
	eor	v3.16b, v3.16b, v15.16b
	cmeq	v15.2d, v1.2d, v11.2d
	and	v4.16b, v17.16b, v4.16b
	and	v15.16b, v18.16b, v15.16b
	eor	v3.16b, v3.16b, v4.16b
	cmeq	v4.2d, v1.2d, v12.2d
	eor	v3.16b, v3.16b, v15.16b
	cmeq	v15.2d, v1.2d, v13.2d
	and	v4.16b, v19.16b, v4.16b
	and	v15.16b, v20.16b, v15.16b
	eor	v3.16b, v3.16b, v4.16b
	cmeq	v4.2d, v1.2d, v14.2d
	eor	v3.16b, v3.16b, v15.16b
	dup	v15.2d, x11
	and	v4.16b, v21.16b, v4.16b
	cmeq	v15.2d, v1.2d, v15.2d
	eor	v3.16b, v3.16b, v4.16b
	dup	v4.2d, x12
	and	v15.16b, v22.16b, v15.16b
	cmeq	v4.2d, v1.2d, v4.2d
	eor	v3.16b, v3.16b, v15.16b
	dup	v15.2d, x13
	and	v4.16b, v23.16b, v4.16b
	cmeq	v15.2d, v1.2d, v15.2d
	cmeq	v1.2d, v1.2d, v27.2d
	eor	v3.16b, v3.16b, v4.16b
	and	v4.16b, v24.16b, v15.16b
	and	v1.16b, v25.16b, v1.16b
	mov	v15.16b, v0.16b
	eor	v3.16b, v3.16b, v4.16b
	dup	v4.2d, x14
	eor	v1.16b, v3.16b, v1.16b
	sub	v3.2d, v26.2d, v4.2d
	ushl	v4.2d, v1.2d, v26.2d
	ushl	v3.2d, v1.2d, v3.2d
	mov	v1.16b, v2.16b
	add	v26.2d, v26.2d, v11.2d
	eor	v0.16b, v4.16b, v0.16b
	eor	v2.16b, v3.16b, v2.16b
	b.ne	.LBB1_2
// %bb.3:
	adrp	x11, .LCPI1_1
	dup	v4.2d, x10
	mov	w10, #15
	ubfx	x12, x9, #62, #1
	neg	x12, x12
	ldr	q3, [x11, :lo12:.LCPI1_1]
	ubfx	x11, x9, #61, #1
	neg	x11, x11
	and	x16, x12, x8, lsl #62
	and	x15, x11, x8, lsl #61
	and	x11, x11, x8, lsr #3
	orr	v3.16b, v4.16b, v3.16b
	dup	v4.2d, x10
	ubfx	x10, x9, #60, #1
	asr	x9, x9, #63
	neg	x10, x10
	and	x13, x9, x8, lsl #63
	and	x9, x9, x8, lsr #1
	and	x14, x10, x8, lsl #60
	cmhi	v3.2d, v4.2d, v3.2d
	and	x10, x10, x8, lsr #4
	eor	x9, x10, x9
	and	x8, x12, x8, lsr #2
	eor	x9, x9, x11
	eor	x12, x14, x13
	eor	x8, x9, x8
	eor	x10, x12, x15
	bif	v0.16b, v15.16b, v3.16b
	eor	x10, x10, x16
	bit	v1.16b, v2.16b, v3.16b
	ext	v2.16b, v0.16b, v0.16b, #8
	ext	v3.16b, v1.16b, v1.16b, #8
	eor	v0.8b, v0.8b, v2.8b
	eor	v1.8b, v1.8b, v3.8b
	fmov	x9, d0
	fmov	x11, d1
	eor	x9, x10, x9
	eor	x8, x8, x11
	stp	x9, x8, [x0]
	b	.LBB1_30
.LBB1_4:
	add	x8, x3, #1
	mov	x23, x3
	lsr	x3, x8, #1
	mov	x21, x4
	lsl	x20, x3, #3
	mov	x1, x26
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	and	x8, x8, #0xfffffffffffffffe
	add	x9, x4, x20
	add	x27, x4, x3, lsl #5
	add	x28, x0, x8, lsl #3
	mov	x2, x25
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	add	x8, x9, x20
	mov	x4, x27
	lsr	x22, x23, #1
	add	x24, x26, x20
	add	x19, x25, x20
	stp	x9, x8, [sp, #16]               // 16-byte Folded Spill
	str	x0, [sp, #64]                   // 8-byte Folded Spill
	str	x3, [sp, #48]                   // 8-byte Folded Spill
	bl	karatsuba
	mov	x0, x28
	mov	x1, x24
	mov	x2, x19
	mov	x3, x22
	mov	x4, x27
	str	x28, [sp]                       // 8-byte Folded Spill
	mov	x19, x21
	bl	karatsuba
	cbz	x23, .LBB1_7
// %bb.5:
	mov	x8, x26
	mov	x9, x25
	mov	x10, x19
	mov	x11, x22
.LBB1_6:                                // =>This Inner Loop Header: Depth=1
	ldr	x12, [x8, x20]
	subs	x11, x11, #1
	ldr	x13, [x8], #8
	eor	x12, x12, x13
	str	x12, [x10]
	ldr	x12, [x9, x20]
	ldr	x13, [x9], #8
	eor	x12, x12, x13
	str	x12, [x10, x20]
	add	x10, x10, #8
	b.ne	.LBB1_6
.LBB1_7:
	ldr	x20, [sp, #48]                  // 8-byte Folded Reload
	ldr	x2, [sp, #16]                   // 8-byte Folded Reload
	cmp	x22, x20
	b.hs	.LBB1_9
// %bb.8:
	lsl	x8, x22, #3
	ldr	x9, [x26, x8]
	str	x9, [x19, x8]
	ldr	x9, [x25, x8]
	str	x9, [x2, x8]
.LBB1_9:
	ldr	x21, [sp, #24]                  // 8-byte Folded Reload
	mov	x1, x19
	mov	x3, x20
	mov	x4, x27
	mov	x0, x21
	bl	karatsuba
	ldr	x14, [sp, #64]                  // 8-byte Folded Reload
	ldr	x15, [sp, #32]                  // 8-byte Folded Reload
	cbz	x15, .LBB1_16
// %bb.10:
	cmp	x15, #4
	b.lo	.LBB1_13
// %bb.11:
	add	x8, x14, x15, lsl #3
	cmp	x21, x8
	b.hs	.LBB1_31
// %bb.12:
	add	x8, x19, x20, lsl #5
	cmp	x8, x14
	b.ls	.LBB1_31
.LBB1_13:
	mov	x8, xzr
.LBB1_14:
	add	x10, x8, x15
	sub	x9, x8, x15
	add	x8, x14, x8, lsl #3
	add	x10, x19, x10, lsl #3
.LBB1_15:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	adds	x9, x9, #1
	ldr	x12, [x8], #8
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.lo	.LBB1_15
.LBB1_16:
	ands	x8, x23, #0xfffffffffffffffe
	b.eq	.LBB1_23
// %bb.17:
	cmp	x8, #4
	b.lo	.LBB1_20
// %bb.18:
	add	x9, x8, x15
	lsl	x9, x9, #3
	add	x10, x14, x9
	cmp	x21, x10
	b.hs	.LBB1_34
// %bb.19:
	ldr	x10, [sp]                       // 8-byte Folded Reload
	add	x9, x19, x9
	cmp	x10, x9
	b.hs	.LBB1_34
.LBB1_20:
	mov	x9, xzr
.LBB1_21:
	add	x10, x9, x15
	sub	x8, x9, x8
	lsl	x10, x10, #3
	add	x9, x14, x10
	add	x10, x19, x10
.LBB1_22:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	adds	x8, x8, #1
	ldr	x12, [x9], #8
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.lo	.LBB1_22
.LBB1_23:
	cbz	x15, .LBB1_30
// %bb.24:
	cmp	x15, #4
	b.lo	.LBB1_27
// %bb.25:
	add	x10, x14, x20, lsl #3
	add	x8, x19, x20, lsl #5
	cmp	x10, x8
	b.hs	.LBB1_37
// %bb.26:
	mov	w8, #24
	madd	x8, x20, x8, x14
	cmp	x21, x8
	b.hs	.LBB1_37
.LBB1_27:
	mov	x8, xzr
.LBB1_28:
	add	x9, x8, x15
	add	x10, x8, x20
	sub	x8, x8, x15
	add	x9, x19, x9, lsl #3
	add	x10, x14, x10, lsl #3
.LBB1_29:                               // =>This Inner Loop Header: Depth=1
	ldr	x11, [x10]
	adds	x8, x8, #1
	ldr	x12, [x9], #8
	eor	x11, x12, x11
	str	x11, [x10], #8
	b.lo	.LBB1_29
.LBB1_30:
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
	ret
.LBB1_31:
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	add	x10, x19, x15, lsl #3
	add	x10, x10, #16
	add	x11, x14, #16
	and	x9, x8, #0x2
	sub	x8, x15, x9
	mov	x12, x8
.LBB1_32:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x10, #-16]
	subs	x12, x12, #4
	ldp	q2, q3, [x11, #-16]
	add	x11, x11, #32
	eor	v0.16b, v2.16b, v0.16b
	eor	v1.16b, v3.16b, v1.16b
	stp	q0, q1, [x10, #-16]
	add	x10, x10, #32
	b.ne	.LBB1_32
// %bb.33:
	cbz	x9, .LBB1_16
	b	.LBB1_14
.LBB1_34:
	and	x10, x23, #0x2
	lsl	x11, x15, #3
	sub	x9, x8, x10
	add	x12, x11, #16
	add	x11, x19, x12
	add	x12, x14, x12
	mov	x13, x9
.LBB1_35:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x11, #-16]
	subs	x13, x13, #4
	ldp	q2, q3, [x12, #-16]
	add	x12, x12, #32
	eor	v0.16b, v2.16b, v0.16b
	eor	v1.16b, v3.16b, v1.16b
	stp	q0, q1, [x11, #-16]
	add	x11, x11, #32
	b.ne	.LBB1_35
// %bb.36:
	cbz	x10, .LBB1_23
	b	.LBB1_21
.LBB1_37:
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	add	x11, x19, x15, lsl #3
	add	x10, x10, #16
	add	x11, x11, #16
	and	x9, x8, #0x2
	sub	x8, x15, x9
	mov	x12, x8
.LBB1_38:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x10, #-16]
	subs	x12, x12, #4
	ldp	q2, q3, [x11, #-16]
	add	x11, x11, #32
	eor	v0.16b, v2.16b, v0.16b
	eor	v1.16b, v3.16b, v1.16b
	stp	q0, q1, [x10, #-16]
	add	x10, x10, #32
	b.ne	.LBB1_38
// %bb.39:
	cbz	x9, .LBB1_30
	b	.LBB1_28
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        // -- End function
	.ident	"Debian clang version 14.0.6"
	.section	".note.GNU-stack","",@progbits
	.addrsig
