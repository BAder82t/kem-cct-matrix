	.text
	.intel_syntax noprefix
	.file	"decrypt.c"
	.globl	PQCLEAN_MCELIECE348864_CLEAN_decrypt # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_decrypt
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_decrypt,@function
PQCLEAN_MCELIECE348864_CLEAN_decrypt:   # @PQCLEAN_MCELIECE348864_CLEAN_decrypt
	.cfi_startproc
# %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	push	r15
	.cfi_def_cfa_offset 24
	push	r14
	.cfi_def_cfa_offset 32
	push	r12
	.cfi_def_cfa_offset 40
	push	rbx
	.cfi_def_cfa_offset 48
	sub	rsp, 15200
	.cfi_def_cfa_offset 15248
	.cfi_offset rbx, -48
	.cfi_offset r12, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	r14, rsi
	mov	rbx, rdi
	movups	xmm0, xmmword ptr [rdx]
	movups	xmm1, xmmword ptr [rdx + 16]
	movups	xmm2, xmmword ptr [rdx + 32]
	movups	xmm3, xmmword ptr [rdx + 48]
	movaps	xmmword ptr [rsp + 656], xmm0
	movaps	xmmword ptr [rsp + 672], xmm1
	movaps	xmmword ptr [rsp + 688], xmm2
	movaps	xmmword ptr [rsp + 704], xmm3
	movups	xmm0, xmmword ptr [rdx + 64]
	movaps	xmmword ptr [rsp + 720], xmm0
	movups	xmm0, xmmword ptr [rdx + 80]
	movaps	xmmword ptr [rsp + 736], xmm0
	lea	rdi, [rsp + 752]
	xor	r15d, r15d
	mov	edx, 340
	xor	esi, esi
	call	memset@PLT
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lea	rdi, [r14 + r15]
	call	PQCLEAN_MCELIECE348864_CLEAN_load_gf@PLT
	mov	word ptr [rsp + r15 + 512], ax
	add	r15, 2
	cmp	r15, 128
	jne	.LBB0_1
# %bb.2:
	mov	word ptr [rsp + 640], 1
	add	r14, r15
	lea	r15, [rsp + 8224]
	mov	rdi, r15
	mov	rsi, r14
	call	PQCLEAN_MCELIECE348864_CLEAN_support_gen@PLT
	lea	r14, [rsp + 256]
	lea	rsi, [rsp + 512]
	lea	rcx, [rsp + 656]
	mov	rdi, r14
	mov	rdx, r15
	call	PQCLEAN_MCELIECE348864_CLEAN_synd@PLT
	lea	r12, [rsp + 1104]
	mov	rdi, r12
	mov	rsi, r14
	call	PQCLEAN_MCELIECE348864_CLEAN_bm@PLT
	lea	rdi, [rsp + 1248]
	mov	rsi, r12
	mov	rdx, r15
	call	PQCLEAN_MCELIECE348864_CLEAN_root@PLT
	xor	r14d, r14d
	mov	edx, 436
	mov	rdi, rbx
	xor	esi, esi
	call	memset@PLT
	xor	ebp, ebp
	.p2align	4, 0x90
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movzx	edi, word ptr [rsp + 2*r14 + 1248]
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_iszero@PLT
                                        # kill: def $ax killed $ax def $eax
	and	eax, 1
	mov	ecx, r14d
	and	cl, 7
	mov	edx, eax
	shl	dl, cl
	mov	ecx, r14d
	shr	ecx, 3
	or	byte ptr [rbx + rcx], dl
	add	ebp, eax
	inc	r14
	cmp	r14, 3488
	jne	.LBB0_3
# %bb.4:
	mov	rdi, rsp
	lea	rsi, [rsp + 512]
	lea	rdx, [rsp + 8224]
	mov	rcx, rbx
	call	PQCLEAN_MCELIECE348864_CLEAN_synd@PLT
	xor	ebp, 64
	movzx	eax, bp
	movd	xmm0, eax
	movdqa	xmm1, xmmword ptr [rsp]
	movdqa	xmm3, xmmword ptr [rsp + 16]
	movdqa	xmm4, xmmword ptr [rsp + 32]
	movdqa	xmm2, xmmword ptr [rsp + 48]
	pxor	xmm1, xmmword ptr [rsp + 256]
	pxor	xmm3, xmmword ptr [rsp + 272]
	pxor	xmm4, xmmword ptr [rsp + 288]
	pxor	xmm2, xmmword ptr [rsp + 304]
	por	xmm4, xmm1
	por	xmm2, xmm3
	movdqa	xmm3, xmmword ptr [rsp + 64]
	movdqa	xmm5, xmmword ptr [rsp + 80]
	pxor	xmm3, xmmword ptr [rsp + 320]
	pxor	xmm5, xmmword ptr [rsp + 336]
	por	xmm3, xmm4
	movdqa	xmm4, xmmword ptr [rsp + 96]
	pxor	xmm4, xmmword ptr [rsp + 352]
	movdqa	xmm1, xmmword ptr [rsp + 112]
	por	xmm4, xmm3
	pxor	xmm1, xmmword ptr [rsp + 368]
	por	xmm1, xmm5
	por	xmm1, xmm2
	movdqa	xmm2, xmmword ptr [rsp + 128]
	movdqa	xmm3, xmmword ptr [rsp + 144]
	pxor	xmm2, xmmword ptr [rsp + 384]
	por	xmm2, xmm4
	por	xmm2, xmm0
	pxor	xmm3, xmmword ptr [rsp + 400]
	movdqa	xmm0, xmmword ptr [rsp + 160]
	movdqa	xmm4, xmmword ptr [rsp + 176]
	pxor	xmm0, xmmword ptr [rsp + 416]
	pxor	xmm4, xmmword ptr [rsp + 432]
	por	xmm4, xmm3
	movdqa	xmm3, xmmword ptr [rsp + 192]
	pxor	xmm3, xmmword ptr [rsp + 448]
	movdqa	xmm5, xmmword ptr [rsp + 208]
	por	xmm3, xmm0
	pxor	xmm5, xmmword ptr [rsp + 464]
	por	xmm5, xmm4
	por	xmm5, xmm1
	movdqa	xmm0, xmmword ptr [rsp + 224]
	movdqa	xmm1, xmmword ptr [rsp + 240]
	pxor	xmm0, xmmword ptr [rsp + 480]
	por	xmm0, xmm3
	por	xmm0, xmm2
	pxor	xmm1, xmmword ptr [rsp + 496]
	por	xmm1, xmm5
	por	xmm1, xmm0
	pshufd	xmm0, xmm1, 238                 # xmm0 = xmm1[2,3,2,3]
	por	xmm0, xmm1
	pshufd	xmm1, xmm0, 85                  # xmm1 = xmm0[1,1,1,1]
	por	xmm1, xmm0
	movdqa	xmm0, xmm1
	psrld	xmm0, 16
	por	xmm0, xmm1
	movd	eax, xmm0
	neg	eax
	movzx	eax, ax
	shr	eax, 15
	add	rsp, 15200
	.cfi_def_cfa_offset 48
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r14
	.cfi_def_cfa_offset 24
	pop	r15
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end0:
	.size	PQCLEAN_MCELIECE348864_CLEAN_decrypt, .Lfunc_end0-PQCLEAN_MCELIECE348864_CLEAN_decrypt
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
