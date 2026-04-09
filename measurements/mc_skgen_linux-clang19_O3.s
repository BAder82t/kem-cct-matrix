	.text
	.intel_syntax noprefix
	.file	"sk_gen.c"
	.globl	PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen,@function
PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen: # @PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen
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
	sub	rsp, 8392
	.cfi_def_cfa_offset 8448
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	r14, rsi
	mov	qword ptr [rsp + 32], rdi       # 8-byte Spill
	mov	word ptr [rsp + 64], 1
	xorps	xmm0, xmm0
	movups	xmmword ptr [rsp + 66], xmm0
	movups	xmmword ptr [rsp + 82], xmm0
	movups	xmmword ptr [rsp + 98], xmm0
	movups	xmmword ptr [rsp + 114], xmm0
	movups	xmmword ptr [rsp + 130], xmm0
	movups	xmmword ptr [rsp + 146], xmm0
	movups	xmmword ptr [rsp + 162], xmm0
	movups	xmmword ptr [rsp + 176], xmm0
	movups	xmm0, xmmword ptr [rsi]
	movups	xmm1, xmmword ptr [rsi + 16]
	movups	xmm2, xmmword ptr [rsi + 32]
	movups	xmm3, xmmword ptr [rsi + 48]
	movaps	xmmword ptr [rsp + 192], xmm0
	movaps	xmmword ptr [rsp + 208], xmm1
	movaps	xmmword ptr [rsp + 224], xmm2
	movaps	xmmword ptr [rsp + 240], xmm3
	movups	xmm0, xmmword ptr [rsi + 64]
	movaps	xmmword ptr [rsp + 256], xmm0
	movups	xmm0, xmmword ptr [rsi + 80]
	movaps	xmmword ptr [rsp + 272], xmm0
	movups	xmm0, xmmword ptr [rsi + 96]
	movaps	xmmword ptr [rsp + 288], xmm0
	movups	xmm0, xmmword ptr [rsi + 112]
	movaps	xmmword ptr [rsp + 304], xmm0
	mov	ebx, 63
	lea	r15, [rsp + 320]
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lea	rsi, [r15 - 128]
	mov	rdi, r15
	mov	rdx, r14
	call	PQCLEAN_MCELIECE348864_CLEAN_GF_mul@PLT
	sub	r15, -128
	dec	rbx
	jne	.LBB0_1
# %bb.2:
	mov	r14d, 1
	lea	r15, [rsp + 64]
	mov	r12d, 8320
	lea	rax, [rsp + 66]
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	xor	eax, eax
	mov	qword ptr [rsp + 24], r15       # 8-byte Spill
	jmp	.LBB0_3
	.p2align	4, 0x90
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	mov	r14, qword ptr [rsp + 48]       # 8-byte Reload
	inc	r14
	add	qword ptr [rsp + 16], 130       # 8-byte Folded Spill
	add	r15, 130
	add	r12, -128
	sub	qword ptr [rsp + 24], -128      # 8-byte Folded Spill
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rax, rcx
	cmp	rcx, 64
	je	.LBB0_11
.LBB0_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_5 Depth 2
                                        #       Child Loop BB0_6 Depth 3
                                        #     Child Loop BB0_18 Depth 2
                                        #     Child Loop BB0_13 Depth 2
                                        #       Child Loop BB0_15 Depth 3
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
	cmp	rax, 62
	ja	.LBB0_8
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rax, rcx
	shl	rax, 7
	add	rax, rsp
	add	rax, 64
	lea	rbx, [rax + 2*rcx]
	mov	r13, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rbp, r14
	.p2align	4, 0x90
.LBB0_5:                                #   Parent Loop BB0_3 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_6 Depth 3
	movzx	edi, word ptr [rbx]
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_iszero@PLT
	xor	ecx, ecx
	.p2align	4, 0x90
.LBB0_6:                                #   Parent Loop BB0_3 Depth=1
                                        #     Parent Loop BB0_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movzx	edx, word ptr [r13 + rcx]
	and	dx, ax
	xor	word ptr [r15 + rcx], dx
	sub	rcx, -128
	cmp	r12, rcx
	jne	.LBB0_6
# %bb.7:                                #   in Loop: Header=BB0_5 Depth=2
	inc	rbp
	add	r13, 2
	cmp	rbp, 64
	jne	.LBB0_5
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	mov	rbx, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rax, rbx
	shl	rax, 7
	lea	r13, [rsp + rax]
	add	r13, 64
	movzx	edi, word ptr [r13 + 2*rbx]
	call	PQCLEAN_MCELIECE348864_CLEAN_crypto_uint16_zero_mask@PLT
	test	ax, ax
	jne	.LBB0_9
# %bb.17:                               #   in Loop: Header=BB0_3 Depth=1
	mov	qword ptr [rsp + 48], r14       # 8-byte Spill
	lea	rax, [rbx + 1]
	mov	qword ptr [rsp + 40], rax       # 8-byte Spill
	mov	qword ptr [rsp + 56], r13       # 8-byte Spill
	lea	rax, [2*rbx]
	add	rax, r13
	movzx	edi, word ptr [rax]
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_inv@PLT
	movzx	ebp, ax
	xor	ebx, ebx
	.p2align	4, 0x90
.LBB0_18:                               #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movzx	edi, word ptr [r15 + rbx]
	mov	esi, ebp
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_mul@PLT
	mov	word ptr [r15 + rbx], ax
	sub	rbx, -128
	cmp	r12, rbx
	jne	.LBB0_18
# %bb.19:                               #   in Loop: Header=BB0_3 Depth=1
	mov	rbx, qword ptr [rsp + 24]       # 8-byte Reload
	xor	r13d, r13d
	jmp	.LBB0_13
	.p2align	4, 0x90
.LBB0_16:                               #   in Loop: Header=BB0_13 Depth=2
	inc	r13
	add	rbx, 2
	cmp	r13, 64
	je	.LBB0_10
.LBB0_13:                               #   Parent Loop BB0_3 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_15 Depth 3
	cmp	r13, qword ptr [rsp + 8]        # 8-byte Folded Reload
	je	.LBB0_16
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=2
	mov	rax, qword ptr [rsp + 56]       # 8-byte Reload
	movzx	ebp, word ptr [rax + 2*r13]
	xor	r14d, r14d
	.p2align	4, 0x90
.LBB0_15:                               #   Parent Loop BB0_3 Depth=1
                                        #     Parent Loop BB0_13 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movzx	edi, word ptr [r15 + r14]
	mov	esi, ebp
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_mul@PLT
	xor	word ptr [rbx + r14], ax
	sub	r14, -128
	cmp	r12, r14
	jne	.LBB0_15
	jmp	.LBB0_16
.LBB0_9:
	mov	eax, -1
	jmp	.LBB0_12
.LBB0_11:
	movaps	xmm0, xmmword ptr [rsp + 8368]
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	movups	xmmword ptr [rax + 112], xmm0
	movaps	xmm0, xmmword ptr [rsp + 8352]
	movups	xmmword ptr [rax + 96], xmm0
	movaps	xmm0, xmmword ptr [rsp + 8336]
	movups	xmmword ptr [rax + 80], xmm0
	movaps	xmm0, xmmword ptr [rsp + 8320]
	movups	xmmword ptr [rax + 64], xmm0
	movaps	xmm0, xmmword ptr [rsp + 8256]
	movaps	xmm1, xmmword ptr [rsp + 8272]
	movaps	xmm2, xmmword ptr [rsp + 8288]
	movaps	xmm3, xmmword ptr [rsp + 8304]
	movups	xmmword ptr [rax + 48], xmm3
	movups	xmmword ptr [rax + 32], xmm2
	movups	xmmword ptr [rax + 16], xmm1
	movups	xmmword ptr [rax], xmm0
	xor	eax, eax
.LBB0_12:
	add	rsp, 8392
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
	.size	PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen, .Lfunc_end0-PQCLEAN_MCELIECE348864_CLEAN_genpoly_gen
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
