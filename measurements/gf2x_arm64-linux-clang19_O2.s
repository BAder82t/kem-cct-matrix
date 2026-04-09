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
	mov	x1, x21
	add	x4, x4, #336
	mov	x2, x20
	mov	w3, #277                        // =0x115
	bl	karatsuba
	mov	x8, xzr
	add	x9, x19, #16
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	add	x10, x22, x8
	ldr	q0, [x10, #2208]
	ldr	q1, [x10, #2224]
	add	x11, x10, #2216
	add	x12, x10, #2232
	ldp	q3, q4, [x10]
	ushr	v0.2d, v0.2d, #5
	ushr	v1.2d, v1.2d, #5
	ldr	q2, [x11]
	ldr	q5, [x12]
	add	x10, x9, x8
	add	x8, x8, #32
	shl	v2.2d, v2.2d, #59
	cmp	x8, #2208
	eor	v0.16b, v3.16b, v0.16b
	shl	v3.2d, v5.2d, #59
	eor	v1.16b, v4.16b, v1.16b
	eor	v0.16b, v0.16b, v2.16b
	eor	v1.16b, v1.16b, v3.16b
	stp	q0, q1, [x10, #-16]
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
	sub	sp, sp, #384
	.cfi_def_cfa_offset 384
	stp	d15, d14, [sp, #224]            // 16-byte Folded Spill
	stp	d13, d12, [sp, #240]            // 16-byte Folded Spill
	stp	d11, d10, [sp, #256]            // 16-byte Folded Spill
	stp	d9, d8, [sp, #272]              // 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #304]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #320]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            // 16-byte Folded Spill
	add	x29, sp, #288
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
	mov	x24, x4
	mov	x28, x0
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	cmp	x3, #1
	mov	x0, x28
	b.eq	.LBB1_9
// %bb.2:                               //   in Loop: Header=BB1_1 Depth=1
	add	x8, x3, #1
	mov	x19, x24
	mov	x23, x3
	lsr	x28, x8, #1
	and	x20, x8, #0xfffffffffffffffe
	lsr	x21, x3, #1
	add	x26, x0, x20, lsl #3
	mov	x22, x1
	stur	x0, [x29, #-128]                // 8-byte Folded Spill
	lsl	x27, x28, #3
	mov	x3, x28
	mov	x25, x2
	add	x8, x24, x27
	add	x24, x24, x28, lsl #5
	add	x11, x8, x27
	stur	x8, [x29, #-112]                // 8-byte Folded Spill
	mov	x4, x24
	stur	x11, [x29, #-96]                // 8-byte Folded Spill
	bl	karatsuba
	add	x1, x22, x27
	add	x2, x25, x27
	mov	x0, x26
	mov	x3, x21
	mov	x4, x24
	bl	karatsuba
	ldur	x2, [x29, #-112]                // 8-byte Folded Reload
	mov	x3, x28
	ldur	x28, [x29, #-96]                // 8-byte Folded Reload
	mov	x1, x19
	cbz	x23, .LBB1_1
// %bb.3:
	cmp	x23, #31
	str	x20, [sp, #144]                 // 8-byte Folded Spill
	b.hi	.LBB1_12
// %bb.4:
	mov	x8, xzr
	mov	x20, x19
.LBB1_5:
	add	x10, x23, #1
	lsl	x15, x8, #3
	mov	x9, xzr
	lsr	x11, x10, #1
	add	x10, x20, x15
	add	x12, x8, x11
	add	x11, x10, x11, lsl #3
	sub	x8, x21, x8
	lsl	x14, x12, #3
	add	x12, x25, x15
	add	x15, x22, x15
	add	x13, x25, x14
	add	x14, x22, x14
.LBB1_6:                                // =>This Inner Loop Header: Depth=1
	ldr	x16, [x15, x9, lsl #3]
	ldr	x17, [x14, x9, lsl #3]
	eor	x16, x17, x16
	str	x16, [x10, x9, lsl #3]
	ldr	x16, [x12, x9, lsl #3]
	ldr	x17, [x13, x9, lsl #3]
	eor	x16, x17, x16
	str	x16, [x11, x9, lsl #3]
	add	x9, x9, #1
	cmp	x8, x9
	b.ne	.LBB1_6
.LBB1_7:
	cmp	x21, x3
	b.hs	.LBB1_23
// %bb.8:
	ldr	x8, [x22, x21, lsl #3]
	mov	x0, x28
	mov	x1, x20
	str	x8, [x20, x21, lsl #3]
	mov	x4, x24
	mov	x19, x3
	ldr	x8, [x25, x21, lsl #3]
	str	x8, [x2, x21, lsl #3]
	bl	karatsuba
	ldur	x16, [x29, #-128]               // 8-byte Folded Reload
	b	.LBB1_24
.LBB1_9:
	ldr	x9, [x2]
	ldr	x8, [x1]
	movi	v0.2d, #0000000000000000
	movi	v2.2d, #0000000000000000
	and	x10, x9, #0xfffffffffffffff
	and	x14, x8, #0xf
	dup	v3.2d, x8
	lsl	x11, x10, #1
	cmp	x14, #2
	lsl	x13, x10, #2
	dup	v1.2d, x10
	lsl	x12, x10, #3
	csel	x2, x11, xzr, eq
	cmp	x14, #1
	eor	x15, x11, x10
	csel	x3, x10, xzr, eq
	cmp	x14, #4
	eor	x16, x13, x10
	csel	x5, x13, xzr, eq
	cmp	x14, #8
	stp	q1, q3, [x29, #-112]            // 32-byte Folded Spill
	csel	x7, x12, xzr, eq
	cmp	x14, #3
	dup	v1.2d, x11
	csel	x19, x15, xzr, eq
	cmp	x14, #5
	eor	x17, x12, x10
	lsl	x21, x15, #1
	eor	x6, x2, x3
	eor	x5, x5, x7
	csel	x7, x16, xzr, eq
	cmp	x14, #9
	lsl	x18, x16, #1
	eor	x5, x6, x5
	csel	x6, x17, xzr, eq
	cmp	x14, #6
	stur	q1, [x29, #-128]                // 16-byte Folded Spill
	dup	v3.2d, x15
	dup	v1.2d, x13
	lsl	x1, x15, #2
	eor	x7, x19, x7
	csel	x19, x21, xzr, eq
	cmp	x14, #10
	eor	x5, x5, x7
	eor	x2, x21, x10
	csel	x7, x18, xzr, eq
	cmp	x14, #12
	eor	x5, x5, x6
	csel	x6, x1, xzr, eq
	cmp	x14, #7
	stp	q1, q3, [sp, #128]              // 32-byte Folded Spill
	dup	v3.2d, x16
	dup	v1.2d, x21
	eor	x3, x18, x10
	eor	x7, x19, x7
	csel	x19, x2, xzr, eq
	cmp	x14, #11
	eor	x4, x1, x10
	eor	x5, x5, x7
	csel	x7, x3, xzr, eq
	cmp	x14, #13
	lsl	x20, x2, #1
	eor	x6, x6, x19
	csel	x19, x4, xzr, eq
	stp	q1, q3, [sp, #96]               // 32-byte Folded Spill
	dup	v3.2d, x2
	dup	v1.2d, x12
	eor	x5, x5, x6
	cmp	x14, #14
	eor	x6, x7, x19
	csel	x7, x20, xzr, eq
	cmp	x14, #15
	eor	x14, x5, x6
	eor	x5, x20, x10
	mov	w11, #15                        // =0xf
	mov	w12, #1                         // =0x1
	mov	w13, #2                         // =0x2
	eor	x14, x14, x7
	csel	x6, x5, xzr, eq
	stp	q1, q3, [sp, #64]               // 32-byte Folded Spill
	dup	v3.2d, x17
	dup	v1.2d, x18
	dup	v26.2d, x11
	dup	v27.2d, x12
	dup	v28.2d, x13
	mov	w11, #3                         // =0x3
	mov	w12, #4                         // =0x4
	mov	w13, #5                         // =0x5
	eor	x10, x14, x6
	dup	v29.2d, x11
	dup	v30.2d, x12
	dup	v31.2d, x13
	mov	w11, #6                         // =0x6
	mov	w12, #7                         // =0x7
	mov	w13, #8                         // =0x8
	mov	v0.d[0], x10
	dup	v8.2d, x11
	dup	v9.2d, x12
	dup	v10.2d, x13
	mov	w11, #9                         // =0x9
	mov	w12, #10                        // =0xa
	mov	w13, #11                        // =0xb
	stp	q1, q3, [sp, #32]               // 32-byte Folded Spill
	dup	v3.2d, x3
	dup	v1.2d, x1
	dup	v23.2d, x4
	dup	v24.2d, x20
	dup	v25.2d, x5
	adrp	x10, .LCPI1_0
	dup	v11.2d, x11
	dup	v12.2d, x12
	dup	v13.2d, x13
	ldr	q14, [x10, :lo12:.LCPI1_0]
	mov	x10, #-2                        // =0xfffffffffffffffe
	mov	w11, #12                        // =0xc
	mov	w12, #13                        // =0xd
	mov	w13, #14                        // =0xe
	mov	w14, #64                        // =0x40
	stp	q1, q3, [sp]                    // 32-byte Folded Spill
.LBB1_10:                               // =>This Inner Loop Header: Depth=1
	neg	v1.2d, v14.2d
	ldp	q22, q3, [x29, #-112]           // 32-byte Folded Reload
	add	x10, x10, #2
	cmp	x10, #14
	ushl	v1.2d, v3.2d, v1.2d
	dup	v3.2d, x12
	and	v15.16b, v1.16b, v26.16b
	dup	v1.2d, x11
	cmeq	v4.2d, v15.2d, v27.2d
	cmeq	v5.2d, v15.2d, v28.2d
	cmeq	v6.2d, v15.2d, v29.2d
	cmeq	v7.2d, v15.2d, v30.2d
	cmeq	v16.2d, v15.2d, v31.2d
	cmeq	v17.2d, v15.2d, v8.2d
	cmeq	v19.2d, v15.2d, v10.2d
	cmeq	v18.2d, v15.2d, v9.2d
	cmeq	v20.2d, v15.2d, v11.2d
	and	v4.16b, v22.16b, v4.16b
	ldur	q22, [x29, #-128]               // 16-byte Folded Reload
	cmeq	v1.2d, v15.2d, v1.2d
	cmeq	v3.2d, v15.2d, v3.2d
	cmeq	v21.2d, v15.2d, v12.2d
	and	v5.16b, v22.16b, v5.16b
	ldr	q22, [sp, #144]                 // 16-byte Folded Reload
	and	v6.16b, v22.16b, v6.16b
	ldr	q22, [sp, #128]                 // 16-byte Folded Reload
	and	v3.16b, v23.16b, v3.16b
	eor	v4.16b, v5.16b, v4.16b
	and	v7.16b, v22.16b, v7.16b
	ldr	q22, [sp, #112]                 // 16-byte Folded Reload
	and	v16.16b, v22.16b, v16.16b
	ldr	q22, [sp, #96]                  // 16-byte Folded Reload
	eor	v5.16b, v6.16b, v7.16b
	dup	v6.2d, x13
	and	v17.16b, v22.16b, v17.16b
	ldr	q22, [sp, #64]                  // 16-byte Folded Reload
	and	v19.16b, v22.16b, v19.16b
	ldr	q22, [sp, #48]                  // 16-byte Folded Reload
	cmeq	v6.2d, v15.2d, v6.2d
	eor	v7.16b, v16.16b, v17.16b
	ldr	q16, [sp, #80]                  // 16-byte Folded Reload
	ldr	q17, [sp, #32]                  // 16-byte Folded Reload
	and	v20.16b, v22.16b, v20.16b
	eor	v4.16b, v4.16b, v5.16b
	and	v16.16b, v16.16b, v18.16b
	ldr	q18, [sp]                       // 16-byte Folded Reload
	and	v17.16b, v17.16b, v21.16b
	and	v6.16b, v24.16b, v6.16b
	and	v1.16b, v18.16b, v1.16b
	eor	v18.16b, v19.16b, v20.16b
	cmeq	v19.2d, v15.2d, v13.2d
	eor	v5.16b, v7.16b, v16.16b
	cmeq	v16.2d, v15.2d, v26.2d
	mov	v15.16b, v0.16b
	eor	v1.16b, v1.16b, v3.16b
	ldr	q3, [sp, #16]                   // 16-byte Folded Reload
	eor	v7.16b, v18.16b, v17.16b
	eor	v4.16b, v4.16b, v5.16b
	and	v5.16b, v25.16b, v16.16b
	and	v3.16b, v3.16b, v19.16b
	eor	v1.16b, v1.16b, v6.16b
	eor	v3.16b, v7.16b, v3.16b
	eor	v1.16b, v1.16b, v5.16b
	eor	v3.16b, v4.16b, v3.16b
	dup	v4.2d, x14
	eor	v1.16b, v3.16b, v1.16b
	sub	v3.2d, v14.2d, v4.2d
	ushl	v4.2d, v1.2d, v14.2d
	ushl	v3.2d, v1.2d, v3.2d
	mov	v1.16b, v2.16b
	add	v14.2d, v14.2d, v10.2d
	eor	v0.16b, v4.16b, v0.16b
	eor	v2.16b, v3.16b, v2.16b
	b.ne	.LBB1_10
// %bb.11:
	dup	v3.2d, x10
	adrp	x10, .LCPI1_1
	sbfx	x11, x9, #61, #1
	ldr	q4, [x10, :lo12:.LCPI1_1]
	mov	w10, #15                        // =0xf
	sbfx	x12, x9, #62, #1
	and	x14, x11, x8, lsl #61
	and	x11, x11, x8, lsr #3
	orr	v3.16b, v3.16b, v4.16b
	dup	v4.2d, x10
	sbfx	x10, x9, #60, #1
	asr	x9, x9, #63
	and	x15, x12, x8, lsl #62
	and	x13, x10, x8, lsl #60
	and	x10, x10, x8, lsr #4
	cmhi	v3.2d, v4.2d, v3.2d
	and	x16, x9, x8, lsl #63
	and	x9, x9, x8, lsr #1
	and	x8, x12, x8, lsr #2
	eor	x13, x13, x15
	eor	x9, x11, x9
	eor	x12, x14, x16
	bif	v0.16b, v15.16b, v3.16b
	bit	v1.16b, v2.16b, v3.16b
	eor	x8, x10, x8
	eor	x8, x9, x8
	eor	x10, x12, x13
	ext	v2.16b, v0.16b, v0.16b, #8
	ext	v3.16b, v1.16b, v1.16b, #8
	eor	v0.8b, v0.8b, v2.8b
	eor	v1.8b, v1.8b, v3.8b
	fmov	x11, d0
	fmov	x9, d1
	eor	x10, x10, x11
	eor	x8, x8, x9
	stp	x10, x8, [x0]
	b	.LBB1_44
.LBB1_12:
	sub	x8, x19, x22
	mov	x20, x19
	cmp	x8, #16
	mov	x8, xzr
	b.lo	.LBB1_5
// %bb.13:
	add	x9, x27, x20
	sub	x10, x9, x22
	cmp	x10, #16
	b.lo	.LBB1_5
// %bb.14:
	sub	x10, x20, x25
	cmp	x10, #16
	b.lo	.LBB1_5
// %bb.15:
	sub	x9, x9, x25
	cmp	x9, #16
	b.lo	.LBB1_5
// %bb.16:
	sub	x9, x20, x22
	sub	x9, x9, x27
	cmp	x9, #16
	b.lo	.LBB1_5
// %bb.17:
	add	x9, x27, x25
	sub	x9, x9, x20
	cmp	x9, #16
	b.lo	.LBB1_5
// %bb.18:
	sub	x9, x25, x20
	cmp	x9, #16
	b.lo	.LBB1_5
// %bb.19:
	cmp	x27, #16
	b.lo	.LBB1_5
// %bb.20:
	and	x8, x21, #0x7ffffffffffffffe
	mov	x10, x20
	mov	x11, x25
	mov	x9, x8
	mov	x12, x22
.LBB1_21:                               // =>This Inner Loop Header: Depth=1
	ldr	q0, [x12]
	ldr	q1, [x12, x27]
	subs	x9, x9, #2
	add	x12, x12, #16
	eor	v0.16b, v1.16b, v0.16b
	str	q0, [x10]
	ldr	q0, [x11]
	ldr	q1, [x11, x27]
	add	x11, x11, #16
	eor	v0.16b, v1.16b, v0.16b
	str	q0, [x10, x27]
	add	x10, x10, #16
	b.ne	.LBB1_21
// %bb.22:
	cmp	x21, x8
	b.ne	.LBB1_5
	b	.LBB1_7
.LBB1_23:
	mov	x0, x28
	mov	x1, x20
	mov	x4, x24
	mov	x19, x3
	bl	karatsuba
	ldur	x16, [x29, #-128]               // 8-byte Folded Reload
	cbz	x23, .LBB1_44
.LBB1_24:
	ldr	x17, [sp, #144]                 // 8-byte Folded Reload
	add	x8, x20, x19, lsl #4
	lsl	x9, x23, #3
	cmp	x17, #1
	csinc	x10, x17, xzr, hi
	cmp	x23, #6
	b.ls	.LBB1_27
// %bb.25:
	lsl	x11, x10, #3
	add	x12, x16, x11
	cmp	x28, x12
	b.hs	.LBB1_45
// %bb.26:
	add	x11, x8, x11
	cmp	x11, x16
	b.ls	.LBB1_45
.LBB1_27:
	mov	x11, xzr
.LBB1_28:
	lsl	x12, x11, #3
	add	x13, x9, #8
	sub	x10, x10, x11
	and	x13, x13, #0xfffffffffffffff0
	add	x14, x20, x12
	add	x11, x16, x12
	add	x12, x14, x13
.LBB1_29:                               // =>This Inner Loop Header: Depth=1
	ldr	x13, [x12]
	ldr	x14, [x11], #8
	subs	x10, x10, #1
	eor	x13, x14, x13
	str	x13, [x12], #8
	b.ne	.LBB1_29
.LBB1_30:
	cbz	x23, .LBB1_37
// %bb.31:
	ands	x11, x23, #0xfffffffffffffffe
	csinc	x10, x11, xzr, ne
	cmp	x23, #7
	b.ls	.LBB1_34
// %bb.32:
	lsl	x12, x19, #4
	add	x12, x12, x10, lsl #3
	add	x13, x16, x12
	cmp	x28, x13
	b.hs	.LBB1_51
// %bb.33:
	add	x12, x20, x12
	cmp	x26, x12
	b.hs	.LBB1_51
.LBB1_34:
	mov	x12, xzr
.LBB1_35:
	lsl	x11, x12, #3
	add	x9, x9, #8
	and	x14, x9, #0xfffffffffffffff0
	sub	x9, x10, x12
	add	x13, x16, x11
	add	x11, x20, x11
	add	x10, x13, x14
	add	x11, x11, x14
.LBB1_36:                               // =>This Inner Loop Header: Depth=1
	ldr	x12, [x11]
	ldr	x13, [x10], #8
	subs	x9, x9, #1
	eor	x12, x13, x12
	str	x12, [x11], #8
	b.ne	.LBB1_36
	b	.LBB1_38
.LBB1_37:
	mov	x17, xzr
.LBB1_38:
	cmp	x17, #1
	csinc	x9, x17, xzr, hi
	cmp	x17, #9
	b.ls	.LBB1_41
// %bb.39:
	add	x10, x16, x19, lsl #3
	add	x8, x8, x9, lsl #3
	cmp	x10, x8
	b.hs	.LBB1_48
// %bb.40:
	add	x8, x9, x19
	add	x8, x16, x8, lsl #3
	cmp	x28, x8
	b.hs	.LBB1_48
.LBB1_41:
	mov	x8, xzr
.LBB1_42:
	lsl	x10, x8, #3
	add	x11, x23, #1
	sub	x8, x9, x8
	lsr	x11, x11, #1
	add	x12, x20, x10
	add	x13, x16, x10
	add	x10, x12, x11, lsl #4
	add	x11, x13, x11, lsl #3
.LBB1_43:                               // =>This Inner Loop Header: Depth=1
	ldr	x9, [x11]
	ldr	x12, [x10], #8
	subs	x8, x8, #1
	eor	x9, x12, x9
	str	x9, [x11], #8
	b.ne	.LBB1_43
.LBB1_44:
	.cfi_def_cfa wsp, 384
	ldp	x20, x19, [sp, #368]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #352]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #304]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	ldp	d9, d8, [sp, #272]              // 16-byte Folded Reload
	ldp	d11, d10, [sp, #256]            // 16-byte Folded Reload
	ldp	d13, d12, [sp, #240]            // 16-byte Folded Reload
	ldp	d15, d14, [sp, #224]            // 16-byte Folded Reload
	add	sp, sp, #384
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
.LBB1_45:
	.cfi_restore_state
	add	x11, x9, #8
	add	x13, x16, #16
	and	x12, x11, #0xfffffffffffffff0
	and	x11, x10, #0xfffffffffffffffc
	add	x12, x20, x12
	mov	x14, x11
	add	x12, x12, #16
.LBB1_46:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x13, #-16]
	subs	x14, x14, #4
	ldp	q1, q2, [x12, #-16]
	add	x13, x13, #32
	eor	v0.16b, v0.16b, v1.16b
	eor	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x12, #-16]
	add	x12, x12, #32
	b.ne	.LBB1_46
// %bb.47:
	cmp	x17, x11
	b.ne	.LBB1_28
	b	.LBB1_30
.LBB1_48:
	add	x8, x23, #1
	lsr	x8, x8, #1
	add	x10, x16, x8, lsl #3
	add	x11, x20, x8, lsl #4
	and	x8, x9, #0xfffffffffffffffc
	mov	x12, x8
	add	x10, x10, #16
	add	x11, x11, #16
.LBB1_49:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x11, #-16]
	subs	x12, x12, #4
	ldp	q1, q2, [x10, #-16]
	add	x11, x11, #32
	eor	v0.16b, v0.16b, v1.16b
	eor	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x10, #-16]
	add	x10, x10, #32
	b.ne	.LBB1_49
// %bb.50:
	cmp	x17, x8
	b.ne	.LBB1_42
	b	.LBB1_44
.LBB1_51:
	add	x12, x9, #8
	and	x13, x12, #0xfffffffffffffff0
	and	x12, x10, #0xfffffffffffffffc
	add	x14, x20, x13
	add	x15, x16, x13
	add	x13, x14, #16
	add	x14, x15, #16
	mov	x15, x12
.LBB1_52:                               // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x14, #-16]
	subs	x15, x15, #4
	ldp	q1, q2, [x13, #-16]
	add	x14, x14, #32
	eor	v0.16b, v0.16b, v1.16b
	eor	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x13, #-16]
	add	x13, x13, #32
	b.ne	.LBB1_52
// %bb.53:
	cmp	x11, x12
	b.ne	.LBB1_35
	b	.LBB1_38
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        // -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
