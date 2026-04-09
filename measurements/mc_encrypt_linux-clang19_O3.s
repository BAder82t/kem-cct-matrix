	.text
	.intel_syntax noprefix
	.file	"encrypt.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_encrypt
.LCPI0_0:
	.short	255                             # 0xff
	.short	255                             # 0xff
	.short	255                             # 0xff
	.short	255                             # 0xff
	.short	255                             # 0xff
	.short	255                             # 0xff
	.short	255                             # 0xff
	.short	255                             # 0xff
.LCPI0_1:
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.byte	7                               # 0x7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_2:
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.byte	1                               # 0x1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	16                              # 0x10
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
.LCPI0_4:
	.zero	16,252
	.text
	.globl	PQCLEAN_MCELIECE348864_CLEAN_encrypt
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_encrypt,@function
PQCLEAN_MCELIECE348864_CLEAN_encrypt:   # @PQCLEAN_MCELIECE348864_CLEAN_encrypt
	.cfi_startproc
# %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	push	r15
	.cfi_def_cfa_offset 24
	push	r14
	.cfi_def_cfa_offset 32
	push	r13
	.cfi_def_cfa_offset 40
	push	r12
	.cfi_def_cfa_offset 48
	push	rbx
	.cfi_def_cfa_offset 56
	sub	rsp, 712
	.cfi_def_cfa_offset 768
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	rbx, rdx
	mov	qword ptr [rsp + 8], rsi        # 8-byte Spill
	mov	qword ptr [rsp], rdi            # 8-byte Spill
	lea	r12, [rsp + 128]
	mov	r13d, 1
	.p2align	4, 0x90
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #     Child Loop BB0_4 Depth 2
                                        #     Child Loop BB0_10 Depth 2
                                        #       Child Loop BB0_11 Depth 3
	mov	esi, 256
	mov	rdi, r12
	call	randombytes@PLT
	xor	r14d, r14d
	.p2align	4, 0x90
.LBB0_2:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lea	rdi, [rsp + r14]
	add	rdi, 128
	call	PQCLEAN_MCELIECE348864_CLEAN_load_gf@PLT
	mov	word ptr [rsp + r14 + 128], ax
	add	r14, 2
	cmp	r14, 256
	jne	.LBB0_2
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	xor	r15d, r15d
	xor	ebp, ebp
	.p2align	4, 0x90
.LBB0_4:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movzx	edi, word ptr [rsp + 2*r15 + 128]
	mov	esi, 3488
	call	PQCLEAN_MCELIECE348864_CLEAN_crypto_uint16_smaller_mask@PLT
	test	ax, ax
	je	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
	movzx	eax, word ptr [rsp + 2*r15 + 128]
	movsxd	rcx, ebp
	inc	ebp
	mov	word ptr [rsp + 2*rcx + 576], ax
.LBB0_6:                                #   in Loop: Header=BB0_4 Depth=2
	cmp	r15, 126
	ja	.LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_4 Depth=2
	inc	r15
	cmp	ebp, 64
	jl	.LBB0_4
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	cmp	ebp, 64
	jl	.LBB0_1
# %bb.9:                                #   in Loop: Header=BB0_1 Depth=1
	xor	r15d, r15d
	mov	r12d, 1
	.p2align	4, 0x90
.LBB0_10:                               #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
	movzx	ebp, word ptr [rsp + 2*r12 + 576]
	xor	r14d, r14d
	.p2align	4, 0x90
.LBB0_11:                               #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movzx	esi, word ptr [rsp + 2*r14 + 576]
	mov	edi, ebp
	call	PQCLEAN_MCELIECE348864_CLEAN_crypto_uint32_equal_mask@PLT
	test	eax, eax
	cmovne	r15d, r13d
	inc	r14
	cmp	r12, r14
	jne	.LBB0_11
# %bb.12:                               #   in Loop: Header=BB0_10 Depth=2
	inc	r12
	cmp	r12, 64
	jne	.LBB0_10
# %bb.13:                               #   in Loop: Header=BB0_1 Depth=1
	test	r15d, r15d
	lea	r12, [rsp + 128]
	jne	.LBB0_1
# %bb.14:
	movdqa	xmm14, xmmword ptr [rsp + 576]
	movdqa	xmm15, xmmword ptr [rsp + 592]
	movdqa	xmm1, xmmword ptr [rsp + 608]
	movdqa	xmmword ptr [rsp + 32], xmm1    # 16-byte Spill
	movdqa	xmm6, xmmword ptr [rsp + 624]
	movdqa	xmmword ptr [rsp + 16], xmm6    # 16-byte Spill
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_0] # xmm5 = [255,255,255,255,255,255,255,255]
	movdqa	xmm0, xmm14
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_1] # xmm7 = [7,7,7,7,7,7,7,7,u,u,u,u,u,u,u,u]
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm13, xmmword ptr [rip + .LCPI0_2] # xmm13 = [1,1,1,1,1,1,1,1,u,u,u,u,u,u,u,u]
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	movq	xmm4, qword ptr [rip + .LCPI0_3] # xmm4 = [16,16,16,16,16,16,16,16,0,0,0,0,0,0,0,0]
	pand	xmm2, xmm4
	movdqa	xmm9, xmm4
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm4, xmm4
	pcmpgtb	xmm4, xmm0
	movdqa	xmm3, xmm4
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	movdqa	xmm10, xmmword ptr [rip + .LCPI0_4] # xmm10 = [252,252,252,252,252,252,252,252,252,252,252,252,252,252,252,252]
	pand	xmm4, xmm10
	pand	xmm4, xmm2
	por	xmm4, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm4
	paddb	xmm4, xmm4
	pand	xmm4, xmm2
	por	xmm4, xmm0
	movdqa	xmmword ptr [rsp + 112], xmm4   # 16-byte Spill
	movdqa	xmm0, xmm15
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	pand	xmm2, xmm9
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm4, xmm4
	pcmpgtb	xmm4, xmm0
	movdqa	xmm3, xmm4
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	pand	xmm4, xmm10
	pand	xmm4, xmm2
	por	xmm4, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm4
	paddb	xmm4, xmm4
	pand	xmm4, xmm2
	por	xmm4, xmm0
	movdqa	xmmword ptr [rsp + 96], xmm4    # 16-byte Spill
	movdqa	xmm0, xmm1
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	pand	xmm2, xmm9
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm4, xmm4
	pcmpgtb	xmm4, xmm0
	movdqa	xmm3, xmm4
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	pand	xmm4, xmm10
	pand	xmm4, xmm2
	por	xmm4, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm4
	paddb	xmm4, xmm4
	pand	xmm4, xmm2
	por	xmm4, xmm0
	movdqa	xmmword ptr [rsp + 80], xmm4    # 16-byte Spill
	movdqa	xmm0, xmm6
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	movdqa	xmm6, xmm9
	pand	xmm2, xmm9
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm1, xmm1
	pcmpgtb	xmm1, xmm0
	movdqa	xmm3, xmm1
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	pand	xmm1, xmm10
	pand	xmm1, xmm2
	por	xmm1, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm1
	paddb	xmm1, xmm1
	pand	xmm1, xmm2
	por	xmm1, xmm0
	movdqa	xmmword ptr [rsp + 64], xmm1    # 16-byte Spill
	movdqa	xmm8, xmmword ptr [rsp + 640]
	movdqa	xmm0, xmm8
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	pand	xmm2, xmm9
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm1, xmm1
	pcmpgtb	xmm1, xmm0
	movdqa	xmm3, xmm1
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	pand	xmm1, xmm10
	pand	xmm1, xmm2
	por	xmm1, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm1
	paddb	xmm1, xmm1
	pand	xmm1, xmm2
	por	xmm1, xmm0
	movdqa	xmmword ptr [rsp + 48], xmm1    # 16-byte Spill
	movdqa	xmm4, xmmword ptr [rsp + 656]
	movdqa	xmm0, xmm4
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	pand	xmm2, xmm9
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm9, xmm9
	pcmpgtb	xmm9, xmm0
	movdqa	xmm3, xmm9
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	pand	xmm9, xmm10
	pand	xmm9, xmm2
	por	xmm9, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm9
	paddb	xmm9, xmm9
	pand	xmm9, xmm2
	por	xmm9, xmm0
	movdqa	xmm1, xmmword ptr [rsp + 672]
	movdqa	xmm0, xmm1
	pand	xmm0, xmm5
	packuswb	xmm0, xmm0
	pand	xmm0, xmm7
	psllw	xmm0, 5
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm3, xmm2
	pandn	xmm3, xmm13
	pand	xmm2, xmm6
	por	xmm2, xmm3
	paddb	xmm0, xmm0
	pxor	xmm11, xmm11
	pcmpgtb	xmm11, xmm0
	movdqa	xmm3, xmm11
	pandn	xmm3, xmm2
	psllw	xmm2, 2
	pand	xmm11, xmm10
	pand	xmm11, xmm2
	por	xmm11, xmm3
	paddb	xmm0, xmm0
	pxor	xmm2, xmm2
	pcmpgtb	xmm2, xmm0
	movdqa	xmm0, xmm2
	pandn	xmm0, xmm11
	paddb	xmm11, xmm11
	pand	xmm11, xmm2
	por	xmm11, xmm0
	movdqa	xmm12, xmmword ptr [rsp + 688]
	pand	xmm5, xmm12
	packuswb	xmm5, xmm5
	pand	xmm5, xmm7
	psllw	xmm5, 5
	pxor	xmm0, xmm0
	pcmpgtb	xmm0, xmm5
	movdqa	xmm2, xmm0
	pandn	xmm2, xmm13
	pand	xmm0, xmm6
	por	xmm0, xmm2
	paddb	xmm5, xmm5
	pxor	xmm7, xmm7
	pcmpgtb	xmm7, xmm5
	movdqa	xmm2, xmm7
	pand	xmm7, xmm10
	pandn	xmm2, xmm0
	psllw	xmm0, 2
	pand	xmm7, xmm0
	por	xmm7, xmm2
	paddb	xmm5, xmm5
	pxor	xmm0, xmm0
	pcmpgtb	xmm0, xmm5
	movdqa	xmm2, xmm0
	pandn	xmm2, xmm7
	paddb	xmm7, xmm7
	pand	xmm7, xmm0
	por	xmm7, xmm2
	psrlw	xmm14, 3
	movdqa	xmm13, xmm14
	psrlw	xmm15, 3
	movdqa	xmm5, xmm15
	movdqa	xmm6, xmmword ptr [rsp + 32]    # 16-byte Reload
	psrlw	xmm6, 3
	movdqa	xmm15, xmmword ptr [rsp + 16]   # 16-byte Reload
	psrlw	xmm15, 3
	psrlw	xmm8, 3
	psrlw	xmm4, 3
	psrlw	xmm1, 3
	movdqa	xmm14, xmm1
	psrlw	xmm12, 3
	xor	eax, eax
	.p2align	4, 0x90
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	movd	xmm0, eax
	pshuflw	xmm0, xmm0, 0                   # xmm0 = xmm0[0,0,0,0,4,5,6,7]
	pshufd	xmm0, xmm0, 0                   # xmm0 = xmm0[0,0,0,0]
	movdqa	xmm3, xmm13
	pcmpeqw	xmm3, xmm0
	packsswb	xmm3, xmm3
	pand	xmm3, xmmword ptr [rsp + 112]   # 16-byte Folded Reload
	movdqa	xmm1, xmm5
	pcmpeqw	xmm1, xmm0
	packsswb	xmm1, xmm1
	pand	xmm1, xmmword ptr [rsp + 96]    # 16-byte Folded Reload
	movdqa	xmm2, xmm6
	pcmpeqw	xmm2, xmm0
	packsswb	xmm2, xmm2
	pand	xmm2, xmmword ptr [rsp + 80]    # 16-byte Folded Reload
	por	xmm2, xmm3
	movdqa	xmm3, xmm15
	pcmpeqw	xmm3, xmm0
	packsswb	xmm3, xmm3
	pand	xmm3, xmmword ptr [rsp + 64]    # 16-byte Folded Reload
	por	xmm3, xmm1
	movdqa	xmm1, xmm8
	pcmpeqw	xmm1, xmm0
	packsswb	xmm1, xmm1
	pand	xmm1, xmmword ptr [rsp + 48]    # 16-byte Folded Reload
	movdqa	xmm10, xmm14
	pcmpeqw	xmm10, xmm0
	packsswb	xmm10, xmm10
	pand	xmm10, xmm11
	por	xmm10, xmm1
	por	xmm10, xmm2
	movdqa	xmm1, xmm4
	pcmpeqw	xmm1, xmm0
	packsswb	xmm1, xmm1
	pand	xmm1, xmm9
	pcmpeqw	xmm0, xmm12
	packsswb	xmm0, xmm0
	pand	xmm0, xmm7
	por	xmm0, xmm1
	por	xmm0, xmm3
	por	xmm0, xmm10
	pshufd	xmm1, xmm0, 85                  # xmm1 = xmm0[1,1,1,1]
	por	xmm1, xmm0
	movdqa	xmm0, xmm1
	psrld	xmm0, 16
	por	xmm0, xmm1
	movdqa	xmm1, xmm0
	psrlw	xmm1, 8
	por	xmm1, xmm0
	movd	ecx, xmm1
	mov	byte ptr [rbx + rax], cl
	inc	rax
	cmp	rax, 436
	jne	.LBB0_15
# %bb.16:
	pxor	xmm0, xmm0
	mov	r15, qword ptr [rsp]            # 8-byte Reload
	movdqu	xmmword ptr [r15 + 80], xmm0
	movdqu	xmmword ptr [r15 + 64], xmm0
	movdqu	xmmword ptr [r15 + 48], xmm0
	movdqu	xmmword ptr [r15 + 32], xmm0
	movdqu	xmmword ptr [r15 + 16], xmm0
	movdqu	xmmword ptr [r15], xmm0
	xor	ebp, ebp
	lea	r12, [rsp + 224]
	mov	r14, qword ptr [rsp + 8]        # 8-byte Reload
	.p2align	4, 0x90
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	pxor	xmm0, xmm0
	movdqa	xmmword ptr [rsp + 208], xmm0
	movdqa	xmmword ptr [rsp + 192], xmm0
	movdqa	xmmword ptr [rsp + 176], xmm0
	movdqa	xmmword ptr [rsp + 160], xmm0
	movdqa	xmmword ptr [rsp + 144], xmm0
	movdqa	xmmword ptr [rsp + 128], xmm0
	mov	edx, 340
	mov	rdi, r12
	mov	rsi, r14
	call	memcpy@PLT
	mov	ecx, ebp
	and	cl, 7
	mov	edx, 1
	shl	edx, cl
	mov	eax, ebp
	shr	eax, 3
	or	byte ptr [rsp + rax + 128], dl
	mov	rdx, qword ptr [rbx + 424]
	and	rdx, qword ptr [rsp + 552]
	movdqu	xmm3, xmmword ptr [rbx + 400]
	pand	xmm3, xmmword ptr [rsp + 528]
	movdqu	xmm0, xmmword ptr [rbx + 368]
	pand	xmm0, xmmword ptr [rsp + 496]
	movdqu	xmm2, xmmword ptr [rbx + 336]
	pand	xmm2, xmmword ptr [rsp + 464]
	movdqu	xmm5, xmmword ptr [rbx + 272]
	pand	xmm5, xmmword ptr [rsp + 400]
	movdqu	xmm1, xmmword ptr [rbx + 240]
	pand	xmm1, xmmword ptr [rsp + 368]
	movdqu	xmm7, xmmword ptr [rbx + 176]
	pand	xmm7, xmmword ptr [rsp + 304]
	movdqu	xmm4, xmmword ptr [rbx + 144]
	pand	xmm4, xmmword ptr [rsp + 272]
	movdqu	xmm9, xmmword ptr [rbx + 112]
	pand	xmm9, xmmword ptr [rsp + 240]
	movdqu	xmm6, xmmword ptr [rbx + 80]
	pand	xmm6, xmmword ptr [rsp + 208]
	movdqu	xmm8, xmmword ptr [rbx + 48]
	pand	xmm8, xmmword ptr [rsp + 176]
	pxor	xmm0, xmm3
	movdqu	xmm3, xmmword ptr [rbx + 16]
	pand	xmm3, xmmword ptr [rsp + 144]
	pxor	xmm1, xmm5
	movdqu	xmm10, xmmword ptr [rbx + 384]
	pand	xmm10, xmmword ptr [rsp + 512]
	pxor	xmm4, xmm7
	movdqu	xmm5, xmmword ptr [rbx + 352]
	pand	xmm5, xmmword ptr [rsp + 480]
	pxor	xmm6, xmm9
	movdqu	xmm9, xmmword ptr [rbx + 256]
	pand	xmm9, xmmword ptr [rsp + 384]
	pxor	xmm3, xmm8
	movdqu	xmm7, xmmword ptr [rbx + 224]
	pand	xmm7, xmmword ptr [rsp + 352]
	pxor	xmm5, xmm10
	movdqu	xmm10, xmmword ptr [rbx + 160]
	pand	xmm10, xmmword ptr [rsp + 288]
	pxor	xmm7, xmm9
	movdqu	xmm8, xmmword ptr [rbx + 128]
	pand	xmm8, xmmword ptr [rsp + 256]
	pxor	xmm8, xmm10
	movdqu	xmm9, xmmword ptr [rbx + 304]
	pand	xmm9, xmmword ptr [rsp + 432]
	pxor	xmm1, xmm9
	movdqu	xmm9, xmmword ptr [rbx + 208]
	pand	xmm9, xmmword ptr [rsp + 336]
	pxor	xmm4, xmm9
	movdqu	xmm9, xmmword ptr [rbx + 320]
	pand	xmm9, xmmword ptr [rsp + 448]
	pxor	xmm3, xmm6
	movdqu	xmm6, xmmword ptr [rbx + 288]
	pand	xmm6, xmmword ptr [rsp + 416]
	pxor	xmm7, xmm6
	movdqu	xmm6, xmmword ptr [rbx + 192]
	pand	xmm6, xmmword ptr [rsp + 320]
	pxor	xmm8, xmm6
	movdqu	xmm6, xmmword ptr [rbx + 96]
	pand	xmm6, xmmword ptr [rsp + 224]
	pxor	xmm1, xmm2
	movdqu	xmm2, xmmword ptr [rbx + 64]
	pand	xmm2, xmmword ptr [rsp + 192]
	pxor	xmm3, xmm4
	movdqu	xmm4, xmmword ptr [rbx + 32]
	pand	xmm4, xmmword ptr [rsp + 160]
	pxor	xmm7, xmm9
	movdqu	xmm9, xmmword ptr [rbx]
	pand	xmm9, xmmword ptr [rsp + 128]
	pxor	xmm3, xmm1
	pxor	xmm2, xmm6
	pxor	xmm9, xmm4
	pxor	xmm9, xmm2
	pxor	xmm3, xmm0
	pxor	xmm9, xmm8
	pxor	xmm9, xmm7
	pxor	xmm9, xmm5
	mov	rsi, qword ptr [rbx + 416]
	pxor	xmm9, xmm3
	pshufd	xmm0, xmm9, 238                 # xmm0 = xmm9[2,3,2,3]
	and	rsi, qword ptr [rsp + 544]
	pxor	xmm0, xmm9
	pshufd	xmm1, xmm0, 85                  # xmm1 = xmm0[1,1,1,1]
	pxor	xmm1, xmm0
	movq	xmm0, rdx
	movdqa	xmm2, xmm1
	psrld	xmm2, 16
	pxor	xmm2, xmm1
	movq	xmm1, rsi
	movdqa	xmm3, xmm2
	psrlw	xmm3, 8
	pxor	xmm3, xmm2
	pxor	xmm1, xmm0
	pxor	xmm0, xmm0
	punpcklbw	xmm3, xmm0              # xmm3 = xmm3[0],xmm0[0],xmm3[1],xmm0[1],xmm3[2],xmm0[2],xmm3[3],xmm0[3],xmm3[4],xmm0[4],xmm3[5],xmm0[5],xmm3[6],xmm0[6],xmm3[7],xmm0[7]
	punpcklwd	xmm3, xmm0              # xmm3 = xmm3[0],xmm0[0],xmm3[1],xmm0[1],xmm3[2],xmm0[2],xmm3[3],xmm0[3]
	punpckldq	xmm3, xmm0              # xmm3 = xmm3[0],xmm0[0],xmm3[1],xmm0[1]
	pxor	xmm3, xmm1
	pshufd	xmm0, xmm3, 85                  # xmm0 = xmm3[1,1,1,1]
	pxor	xmm0, xmm3
	movdqa	xmm1, xmm0
	psrld	xmm1, 16
	movzx	edx, byte ptr [rbx + 432]
	and	dl, byte ptr [rsp + 560]
	pxor	xmm1, xmm0
	movzx	esi, byte ptr [rbx + 433]
	and	sil, byte ptr [rsp + 561]
	movdqa	xmm0, xmm1
	psrlw	xmm0, 8
	xor	sil, dl
	movzx	edx, byte ptr [rbx + 434]
	pxor	xmm0, xmm1
	and	dl, byte ptr [rsp + 562]
	xor	dl, sil
	movd	esi, xmm0
	movzx	edi, byte ptr [rbx + 435]
	and	dil, byte ptr [rsp + 563]
	xor	dil, dl
	xor	dil, sil
	mov	edx, edi
	shr	dl, 4
	xor	dl, dil
	mov	esi, edx
	shr	sil, 2
	xor	sil, dl
	mov	edx, esi
	shr	dl
	xor	dl, sil
	and	dl, 1
	movzx	edx, dl
	shl	edx, cl
	or	byte ptr [r15 + rax], dl
	add	r14, 340
	inc	ebp
	cmp	ebp, 768
	jne	.LBB0_17
# %bb.18:
	add	rsp, 712
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	r12
	.cfi_def_cfa_offset 40
	pop	r13
	.cfi_def_cfa_offset 32
	pop	r14
	.cfi_def_cfa_offset 24
	pop	r15
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end0:
	.size	PQCLEAN_MCELIECE348864_CLEAN_encrypt, .Lfunc_end0-PQCLEAN_MCELIECE348864_CLEAN_encrypt
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
