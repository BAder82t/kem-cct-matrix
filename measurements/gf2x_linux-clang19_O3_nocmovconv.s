	.text
	.intel_syntax noprefix
	.file	"gf2x.c"
	.globl	PQCLEAN_HQC128_CLEAN_vect_mul   # -- Begin function PQCLEAN_HQC128_CLEAN_vect_mul
	.p2align	4, 0x90
	.type	PQCLEAN_HQC128_CLEAN_vect_mul,@function
PQCLEAN_HQC128_CLEAN_vect_mul:          # @PQCLEAN_HQC128_CLEAN_vect_mul
	.cfi_startproc
# %bb.0:
	push	r15
	.cfi_def_cfa_offset 16
	push	r14
	.cfi_def_cfa_offset 24
	push	r13
	.cfi_def_cfa_offset 32
	push	r12
	.cfi_def_cfa_offset 40
	push	rbx
	.cfi_def_cfa_offset 48
	sub	rsp, 22160
	.cfi_def_cfa_offset 22208
	.cfi_offset rbx, -48
	.cfi_offset r12, -40
	.cfi_offset r13, -32
	.cfi_offset r14, -24
	.cfi_offset r15, -16
	mov	r14, rdx
	mov	r15, rsi
	mov	rbx, rdi
	lea	r12, [rsp + 4432]
	mov	edx, 17728
	mov	rdi, r12
	xor	esi, esi
	call	memset@PLT
	mov	r13, rsp
	mov	edx, 4432
	mov	rdi, r13
	xor	esi, esi
	call	memset@PLT
	mov	ecx, 277
	mov	rdi, r13
	mov	rsi, r15
	mov	rdx, r14
	mov	r8, r12
	call	karatsuba
	mov	eax, 2
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm0, xmmword ptr [rsp + 8*rax + 2192]
	movdqa	xmm1, xmmword ptr [rsp + 8*rax + 2208]
	psrlq	xmm0, 5
	psrlq	xmm1, 5
	movdqu	xmm2, xmmword ptr [rsp + 8*rax + 2200]
	movdqu	xmm3, xmmword ptr [rsp + 8*rax + 2216]
	psllq	xmm2, 59
	psllq	xmm3, 59
	pxor	xmm0, xmmword ptr [rsp + 8*rax - 16]
	pxor	xmm0, xmm2
	pxor	xmm1, xmmword ptr [rsp + 8*rax]
	pxor	xmm1, xmm3
	movdqu	xmmword ptr [rbx + 8*rax - 16], xmm0
	movdqu	xmmword ptr [rbx + 8*rax], xmm1
	add	rax, 4
	cmp	rax, 278
	jne	.LBB0_1
# %bb.2:
	mov	eax, dword ptr [rsp + 4416]
	shr	eax, 5
	xor	eax, dword ptr [rsp + 2208]
	and	eax, 31
	mov	qword ptr [rbx + 2208], rax
	add	rsp, 22160
	.cfi_def_cfa_offset 48
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end0:
	.size	PQCLEAN_HQC128_CLEAN_vect_mul, .Lfunc_end0-PQCLEAN_HQC128_CLEAN_vect_mul
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function karatsuba
	.type	karatsuba,@function
karatsuba:                              # @karatsuba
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
	sub	rsp, 184
	.cfi_def_cfa_offset 240
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	rbx, rcx
	.p2align	4, 0x90
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	cmp	rbx, 1
	mov	qword ptr [rsp + 88], rdi       # 8-byte Spill
	je	.LBB1_2
# %bb.5:                                #   in Loop: Header=BB1_1 Depth=1
	mov	r15, r8
	mov	r13, rbx
	mov	r14, rbx
	shr	r14
	lea	r12, [rbx + 1]
	mov	rbx, r12
	shr	rbx
	lea	rcx, [r8 + 8*rbx]
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
	lea	rcx, [rcx + 8*rbx]
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
	mov	qword ptr [rsp + 80], r12       # 8-byte Spill
	and	r12, -2
	lea	rcx, [rdi + 8*r12]
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
	mov	rbp, rbx
	shl	rbp, 5
	add	rbp, r8
	lea	rcx, [rsi + 8*rbx]
	mov	qword ptr [rsp + 72], rcx       # 8-byte Spill
	lea	rcx, [rdx + 8*rbx]
	mov	qword ptr [rsp + 64], rcx       # 8-byte Spill
	mov	rcx, rbx
	mov	r8, rbp
	mov	qword ptr [rsp + 40], rdx       # 8-byte Spill
	mov	qword ptr [rsp + 32], rsi       # 8-byte Spill
	call	karatsuba
	mov	rdi, qword ptr [rsp + 48]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 72]       # 8-byte Reload
	mov	rdx, qword ptr [rsp + 64]       # 8-byte Reload
	mov	rcx, r14
	mov	r8, rbp
	call	karatsuba
	mov	r8, rbp
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rsi, r15
	test	r13, r13
	je	.LBB1_1
# %bb.6:
	mov	r9, qword ptr [rsp + 72]        # 8-byte Reload
	mov	rbp, qword ptr [rsp + 64]       # 8-byte Reload
	mov	qword ptr [rsp + 56], r8        # 8-byte Spill
	mov	qword ptr [rsp + 16], r14       # 8-byte Spill
	mov	rcx, rbx
	mov	r14, qword ptr [rsp + 80]       # 8-byte Reload
	mov	r8, r12
	cmp	r13, 51
	ja	.LBB1_13
# %bb.7:
	xor	eax, eax
	mov	rbx, r8
	mov	r12, r15
	mov	rbp, r14
	mov	r15, rcx
	jmp	.LBB1_8
.LBB1_2:
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	r8, 1152921504606846975
	mov	qword ptr [rsp + 56], rax       # 8-byte Spill
	and	r8, rax
	lea	rdi, [r8 + r8]
	mov	r10, rdi
	xor	r10, r8
	lea	r15, [4*r8]
	mov	r11, r15
	xor	r11, r8
	lea	r13, [r10 + r10]
	mov	r14, r13
	xor	r14, r8
	lea	rbx, [8*r8]
	mov	qword ptr [rsp + 24], rbx       # 8-byte Spill
	xor	rbx, r8
	lea	r9, [r11 + r11]
	mov	qword ptr [rsp + 160], r9       # 8-byte Spill
	xor	r9, r8
	lea	r12, [4*r10]
	mov	qword ptr [rsp + 168], r12      # 8-byte Spill
	xor	r12, r8
	lea	rbp, [r14 + r14]
	mov	rax, rbp
	xor	rax, r8
	mov	qword ptr [rsp + 176], rax      # 8-byte Spill
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	esi, 0
	cmove	rsi, r8
	cmp	rcx, 2
	mov	edx, 0
	mov	qword ptr [rsp + 72], rdi       # 8-byte Spill
	cmove	rdx, rdi
	xor	rdx, rsi
	mov	qword ptr [rsp + 152], rdx      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 64], r10       # 8-byte Spill
	cmove	rdx, r10
	mov	qword ptr [rsp + 144], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 48], r15       # 8-byte Spill
	cmove	rdx, r15
	mov	qword ptr [rsp + 112], rdx      # 8-byte Spill
	cmp	rcx, 5
	mov	edx, 0
	mov	qword ptr [rsp + 40], r11       # 8-byte Spill
	cmove	rdx, r11
	mov	qword ptr [rsp + 120], rdx      # 8-byte Spill
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 32], r13       # 8-byte Spill
	cmove	rdx, r13
	mov	qword ptr [rsp + 128], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 80], r14       # 8-byte Spill
	cmove	rdx, r14
	mov	qword ptr [rsp + 136], rdx      # 8-byte Spill
	cmp	rcx, 8
	mov	esi, 0
	cmove	rsi, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	rcx, 9
	mov	r11d, 0
	mov	qword ptr [rsp + 16], rbx       # 8-byte Spill
	cmove	r11, rbx
	cmp	rcx, 10
	mov	edi, 0
	mov	rdx, qword ptr [rsp + 160]      # 8-byte Reload
	mov	r15, rdx
	cmove	rdi, rdx
	mov	qword ptr [rsp + 104], rdi      # 8-byte Spill
	cmp	rcx, 11
	mov	ebx, 0
	mov	r10, r9
	cmove	rbx, r9
	cmp	rcx, 12
	mov	edx, 0
	mov	rdi, qword ptr [rsp + 168]      # 8-byte Reload
	mov	r13, rdi
	cmove	rdx, rdi
	cmp	rcx, 13
	mov	r14d, 0
	mov	r9, r12
	cmove	r14, r12
	cmp	rcx, 14
	mov	edi, 0
	mov	r12, rbp
	cmove	rdi, rbp
	mov	qword ptr [rsp + 96], rdi       # 8-byte Spill
	cmp	rcx, 15
	mov	ecx, 0
	mov	rdi, qword ptr [rsp + 176]      # 8-byte Reload
	mov	rbp, rdi
	cmove	rcx, rdi
	xor	rsi, qword ptr [rsp + 112]      # 8-byte Folded Reload
	xor	rsi, qword ptr [rsp + 152]      # 8-byte Folded Reload
	mov	rdi, qword ptr [rsp + 120]      # 8-byte Reload
	xor	rdi, qword ptr [rsp + 144]      # 8-byte Folded Reload
	xor	rdi, rsi
	xor	r11, qword ptr [rsp + 128]      # 8-byte Folded Reload
	xor	r11, rdi
	xor	rdx, qword ptr [rsp + 104]      # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 136]      # 8-byte Folded Reload
	xor	rdx, r11
	xor	r14, rbx
	xor	r14, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	r14, rdx
	xor	r14, rcx
	mov	edx, 60
	xor	r11d, r11d
	.p2align	4, 0x90
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	ecx, eax
	shr	rsi, cl
	and	esi, 15
	cmp	rsi, 1
	mov	ecx, 0
	cmove	rcx, r8
	cmp	rsi, 2
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 72]       # 8-byte Folded Reload
	xor	rbx, rcx
	cmp	rsi, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 64]       # 8-byte Folded Reload
	cmp	rsi, 4
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 48]       # 8-byte Folded Reload
	xor	rdi, rcx
	xor	rdi, rbx
	cmp	rsi, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 40]       # 8-byte Folded Reload
	cmp	rsi, 6
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 32]       # 8-byte Folded Reload
	xor	rbx, rcx
	cmp	rsi, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 80]       # 8-byte Folded Reload
	xor	rcx, rbx
	xor	rcx, rdi
	mov	edi, 0
	cmp	rsi, 8
	cmove	rdi, qword ptr [rsp + 24]       # 8-byte Folded Reload
	mov	ebx, 0
	cmp	rsi, 9
	cmove	rbx, qword ptr [rsp + 16]       # 8-byte Folded Reload
	xor	rbx, rdi
	cmp	rsi, 10
	mov	edi, 0
	cmove	rdi, r15
	xor	rdi, rbx
	cmp	rsi, 11
	mov	ebx, 0
	cmove	rbx, r10
	xor	rbx, rdi
	xor	rbx, rcx
	mov	ecx, 0
	cmp	rsi, 12
	cmove	rcx, r13
	mov	edi, 0
	cmp	rsi, 13
	cmove	rdi, r9
	xor	rdi, rcx
	cmp	rsi, 14
	mov	ecx, 0
	cmove	rcx, r12
	xor	rcx, rdi
	cmp	rsi, 15
	mov	esi, 0
	cmove	rsi, rbp
	xor	rsi, rcx
	xor	rsi, rbx
	mov	rdi, rsi
	mov	ecx, eax
	shl	rdi, cl
	mov	ecx, edx
	shr	rsi, cl
	xor	r14, rdi
	xor	r11, rsi
	add	rdx, -4
	cmp	rax, 60
	jb	.LBB1_3
# %bb.4:
	mov	r9, qword ptr [rsp + 56]        # 8-byte Reload
	lea	rax, [8*r9]
	sar	rax, 63
	lea	rcx, [4*r9]
	sar	rcx, 63
	lea	rdx, [r9 + r9]
	sar	rdx, 63
	sar	r9, 63
	mov	r10, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rsi, r10
	shl	rsi, 60
	and	rsi, rax
	mov	rdi, r10
	shr	rdi, 4
	and	rdi, rax
	mov	r8, r10
	shl	r8, 61
	and	r8, rcx
	mov	rax, r10
	shr	rax, 3
	and	rax, rcx
	mov	rcx, r10
	shl	rcx, 62
	and	rcx, rdx
	xor	rcx, rsi
	mov	rsi, r10
	shr	rsi, 2
	and	rsi, rdx
	xor	rsi, rdi
	mov	rdx, r10
	shl	rdx, 63
	and	rdx, r9
	xor	rdx, r8
	xor	rdx, rcx
	xor	rdx, r14
	shr	r10
	and	r10, r9
	xor	r10, rax
	xor	r10, rsi
	xor	r10, r11
	mov	rax, qword ptr [rsp + 88]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r10
	jmp	.LBB1_63
.LBB1_13:
	mov	r12, r15
	mov	rax, r15
	mov	r11, qword ptr [rsp + 32]       # 8-byte Reload
	sub	rax, r11
	cmp	rax, 16
	setb	al
	mov	r15, rcx
	lea	rcx, [8*rcx]
	lea	rdx, [r12 + 8*r15]
	mov	rsi, rdx
	sub	rsi, r11
	cmp	rsi, 16
	setb	sil
	mov	rdi, r12
	mov	r10, qword ptr [rsp + 40]       # 8-byte Reload
	sub	rdi, r10
	cmp	rdi, 16
	setb	dil
	or	dil, al
	or	dil, sil
	sub	rdx, r10
	cmp	rdx, 16
	setb	al
	mov	rdx, r12
	sub	rdx, r9
	cmp	rdx, 16
	setb	dl
	or	dl, al
	or	dl, dil
	sub	rbp, r12
	cmp	rbp, 16
	setb	al
	mov	rsi, r10
	sub	rsi, r12
	cmp	rsi, 16
	setb	sil
	or	sil, al
	cmp	rcx, 16
	setb	al
	or	al, sil
	or	al, dl
	test	al, 1
	je	.LBB1_15
# %bb.14:
	xor	eax, eax
	mov	rbx, r8
	mov	rbp, r14
	jmp	.LBB1_8
.LBB1_15:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	and	rax, -2
	lea	rdx, [r10 + rcx]
	lea	rsi, [r11 + rcx]
	add	rcx, r12
	xor	edi, edi
	mov	rbx, r8
	mov	rbp, r14
	.p2align	4, 0x90
.LBB1_16:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r11 + 8*rdi]
	movups	xmm1, xmmword ptr [rsi + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r12 + 8*rdi], xmm1
	movups	xmm0, xmmword ptr [r10 + 8*rdi]
	movups	xmm1, xmmword ptr [rdx + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rcx + 8*rdi], xmm1
	add	rdi, 2
	cmp	rax, rdi
	jne	.LBB1_16
# %bb.17:
	cmp	qword ptr [rsp + 16], rax       # 8-byte Folded Reload
	je	.LBB1_18
.LBB1_8:
	mov	rcx, rax
	or	rcx, 1
	test	r13b, 2
	je	.LBB1_10
# %bb.9:
	lea	rdx, [rax + r15]
	mov	rdi, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rdx]
	xor	rsi, qword ptr [rdi + 8*rax]
	mov	qword ptr [r12 + 8*rax], rsi
	mov	rsi, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdx]
	xor	rdx, qword ptr [rsi + 8*rax]
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	qword ptr [rsi + 8*rax], rdx
	mov	rax, rcx
.LBB1_10:
	cmp	qword ptr [rsp + 16], rcx       # 8-byte Folded Reload
	je	.LBB1_18
# %bb.11:
	mov	rcx, qword ptr [rsp + 16]       # 8-byte Reload
	sub	rcx, rax
	lea	rdx, [r12 + 8*rax]
	add	rdx, 8
	mov	r9, rbp
	shr	r9
	lea	rsi, [rdx + 8*r9]
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	lea	rdi, [r8 + 8*rax]
	add	rdi, 8
	add	r9, rax
	lea	r8, [r8 + 8*r9]
	add	r8, 8
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	lea	r9, [r10 + 8*r9]
	add	r9, 8
	lea	rax, [r10 + 8*rax]
	add	rax, 8
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_12:                               # =>This Inner Loop Header: Depth=1
	mov	r11, qword ptr [r9 + 8*r10 - 8]
	xor	r11, qword ptr [rax + 8*r10 - 8]
	mov	qword ptr [rdx + 8*r10 - 8], r11
	mov	r11, qword ptr [r8 + 8*r10 - 8]
	xor	r11, qword ptr [rdi + 8*r10 - 8]
	mov	qword ptr [rsi + 8*r10 - 8], r11
	mov	r11, qword ptr [r9 + 8*r10]
	xor	r11, qword ptr [rax + 8*r10]
	mov	qword ptr [rdx + 8*r10], r11
	mov	r11, qword ptr [r8 + 8*r10]
	xor	r11, qword ptr [rdi + 8*r10]
	mov	qword ptr [rsi + 8*r10], r11
	add	r10, 2
	cmp	rcx, r10
	jne	.LBB1_12
.LBB1_18:
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	cmp	r14, r15
	jae	.LBB1_20
# %bb.19:
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*r14]
	mov	qword ptr [r12 + 8*r14], rax
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*r14]
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	qword ptr [rdx + 8*r14], rax
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rsi, r12
	mov	rcx, r15
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	call	karatsuba
	mov	r11, qword ptr [rsp + 88]       # 8-byte Reload
	jmp	.LBB1_21
.LBB1_20:
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rsi, r12
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rcx, r15
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	call	karatsuba
	test	r13, r13
	mov	r11, qword ptr [rsp + 88]       # 8-byte Reload
	je	.LBB1_63
.LBB1_21:
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	r13, 8
	ja	.LBB1_29
# %bb.22:
	xor	ecx, ecx
	mov	r9, qword ptr [rsp + 48]        # 8-byte Reload
	jmp	.LBB1_23
.LBB1_29:
	lea	rcx, [r11 + 8*rax]
	cmp	qword ptr [rsp + 8], rcx        # 8-byte Folded Reload
	mov	r9, qword ptr [rsp + 48]        # 8-byte Reload
	jae	.LBB1_32
# %bb.30:
	mov	rcx, r15
	shl	rcx, 4
	add	rcx, r12
	lea	rcx, [rcx + 8*rax]
	cmp	rcx, r11
	jbe	.LBB1_32
# %bb.31:
	xor	ecx, ecx
	jmp	.LBB1_23
.LBB1_32:
	mov	rcx, rax
	and	rcx, -4
	lea	rdx, [8*r13 + 8]
	and	rdx, -16
	add	rdx, r12
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_33:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + 8*rsi - 16]
	movups	xmm1, xmmword ptr [rdx + 8*rsi]
	movups	xmm2, xmmword ptr [r11 + 8*rsi]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r11 + 8*rsi + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + 8*rsi - 16], xmm2
	movups	xmmword ptr [rdx + 8*rsi], xmm0
	add	rsi, 4
	cmp	rcx, rsi
	jne	.LBB1_33
# %bb.34:
	cmp	rbx, rcx
	je	.LBB1_35
.LBB1_23:
	mov	rsi, rax
	mov	rdx, rcx
	and	rsi, 3
	je	.LBB1_26
# %bb.24:
	lea	rdi, [8*r13 + 8]
	and	rdi, -16
	add	rdi, r12
	shl	esi, 3
	mov	rdx, rcx
	.p2align	4, 0x90
.LBB1_25:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r11 + 8*rdx]
	xor	qword ptr [rdi + 8*rdx], r8
	inc	rdx
	add	rsi, -8
	jne	.LBB1_25
.LBB1_26:
	sub	rcx, rax
	cmp	rcx, -4
	ja	.LBB1_35
# %bb.27:
	mov	rax, rbp
	and	rax, -2
	lea	rcx, [r12 + 8*rax]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_28:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [r11 + 8*rdx]
	xor	qword ptr [rcx + 8*rdx - 24], rsi
	mov	rsi, qword ptr [r11 + 8*rdx + 8]
	xor	qword ptr [rcx + 8*rdx - 16], rsi
	mov	rsi, qword ptr [r11 + 8*rdx + 16]
	xor	qword ptr [rcx + 8*rdx - 8], rsi
	mov	rsi, qword ptr [r11 + 8*rdx + 24]
	xor	qword ptr [rcx + 8*rdx], rsi
	add	rdx, 4
	cmp	rax, rdx
	jne	.LBB1_28
.LBB1_35:
	test	r13, r13
	je	.LBB1_36
# %bb.37:
	mov	rax, r13
	and	rax, -2
	cmp	rax, 1
	mov	rcx, rax
	adc	rcx, 0
	cmp	r13, 9
	jbe	.LBB1_38
# %bb.45:
	mov	rdx, r15
	shl	rdx, 4
	lea	rdx, [rdx + 8*rcx]
	lea	rsi, [r11 + rdx]
	cmp	qword ptr [rsp + 8], rsi        # 8-byte Folded Reload
	jae	.LBB1_47
# %bb.46:
	add	rdx, r12
	cmp	r9, rdx
	jae	.LBB1_47
.LBB1_38:
	xor	edx, edx
.LBB1_39:
	mov	rdi, rcx
	mov	rsi, rdx
	and	rdi, 3
	je	.LBB1_42
# %bb.40:
	lea	r8, [8*r13 + 8]
	and	r8, -16
	lea	r9, [r11 + r8]
	add	r8, r12
	mov	rsi, rdx
	.p2align	4, 0x90
.LBB1_41:                               # =>This Inner Loop Header: Depth=1
	mov	r10, qword ptr [r9 + 8*rsi]
	xor	qword ptr [r8 + 8*rsi], r10
	inc	rsi
	dec	rdi
	jne	.LBB1_41
.LBB1_42:
	sub	rdx, rcx
	cmp	rdx, -4
	ja	.LBB1_50
# %bb.43:
	lea	rdx, [8*r13 + 8]
	and	rdx, -16
	lea	rcx, [r11 + rdx]
	add	rcx, 24
	add	rdx, r12
	add	rdx, 24
	.p2align	4, 0x90
.LBB1_44:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [rcx + 8*rsi - 24]
	xor	qword ptr [rdx + 8*rsi - 24], rdi
	mov	rdi, qword ptr [rcx + 8*rsi - 16]
	xor	qword ptr [rdx + 8*rsi - 16], rdi
	mov	rdi, qword ptr [rcx + 8*rsi - 8]
	xor	qword ptr [rdx + 8*rsi - 8], rdi
	mov	rdi, qword ptr [rcx + 8*rsi]
	xor	qword ptr [rdx + 8*rsi], rdi
	add	rsi, 4
	cmp	rax, rsi
	jne	.LBB1_44
	jmp	.LBB1_50
.LBB1_36:
	xor	ebx, ebx
.LBB1_50:
	lea	rcx, [r11 + 8*r15]
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	rbx, 13
	jbe	.LBB1_51
# %bb.58:
	mov	rdx, r15
	shl	rdx, 4
	add	rdx, r12
	lea	rdx, [rdx + 8*rax]
	cmp	rcx, rdx
	jae	.LBB1_60
# %bb.59:
	add	r15, rax
	lea	rdx, [r11 + 8*r15]
	cmp	qword ptr [rsp + 8], rdx        # 8-byte Folded Reload
	jae	.LBB1_60
.LBB1_51:
	xor	edx, edx
.LBB1_52:
	mov	rdi, rax
	mov	rsi, rdx
	and	rdi, 3
	je	.LBB1_55
# %bb.53:
	lea	r8, [8*r13 + 8]
	and	r8, -16
	add	r8, r12
	mov	rsi, rdx
	.p2align	4, 0x90
.LBB1_54:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [r8 + 8*rsi]
	xor	qword ptr [rcx + 8*rsi], r9
	inc	rsi
	dec	rdi
	jne	.LBB1_54
.LBB1_55:
	sub	rdx, rax
	cmp	rdx, -4
	ja	.LBB1_63
# %bb.56:
	shr	rbp
	lea	rax, [r11 + 8*rbp]
	add	rax, 24
	shl	rbp, 4
	lea	rcx, [r12 + rbp]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_57:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rcx + 8*rsi - 24]
	xor	qword ptr [rax + 8*rsi - 24], rdx
	mov	rdx, qword ptr [rcx + 8*rsi - 16]
	xor	qword ptr [rax + 8*rsi - 16], rdx
	mov	rdx, qword ptr [rcx + 8*rsi - 8]
	xor	qword ptr [rax + 8*rsi - 8], rdx
	mov	rdx, qword ptr [rcx + 8*rsi]
	xor	qword ptr [rax + 8*rsi], rdx
	add	rsi, 4
	cmp	rbx, rsi
	jne	.LBB1_57
	jmp	.LBB1_63
.LBB1_60:
	mov	rdx, rax
	and	rdx, -4
	mov	rdi, rbp
	shr	rdi
	lea	rsi, [r11 + 8*rdi]
	add	rsi, 16
	shl	rdi, 4
	add	rdi, r12
	add	rdi, 16
	xor	r8d, r8d
	.p2align	4, 0x90
.LBB1_61:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rsi + 8*r8 - 16]
	movups	xmm1, xmmword ptr [rsi + 8*r8]
	movups	xmm2, xmmword ptr [rdi + 8*r8 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rdi + 8*r8]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsi + 8*r8 - 16], xmm2
	movups	xmmword ptr [rsi + 8*r8], xmm0
	add	r8, 4
	cmp	rdx, r8
	jne	.LBB1_61
# %bb.62:
	cmp	rbx, rdx
	jne	.LBB1_52
.LBB1_63:
	add	rsp, 184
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
.LBB1_47:
	.cfi_def_cfa_offset 240
	mov	rdx, rcx
	and	rdx, -4
	lea	rdi, [8*r13 + 8]
	and	rdi, -16
	lea	rsi, [r12 + rdi]
	add	rsi, 16
	add	rdi, r11
	add	rdi, 16
	xor	r8d, r8d
	.p2align	4, 0x90
.LBB1_48:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rsi + 8*r8 - 16]
	movups	xmm1, xmmword ptr [rsi + 8*r8]
	movups	xmm2, xmmword ptr [rdi + 8*r8 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rdi + 8*r8]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsi + 8*r8 - 16], xmm2
	movups	xmmword ptr [rsi + 8*r8], xmm0
	add	r8, 4
	cmp	rdx, r8
	jne	.LBB1_48
# %bb.49:
	cmp	rax, rdx
	jne	.LBB1_39
	jmp	.LBB1_50
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
