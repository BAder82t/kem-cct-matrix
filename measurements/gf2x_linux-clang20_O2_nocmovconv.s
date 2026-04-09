	.intel_syntax noprefix
	.file	"gf2x.c"
	.text
	.globl	PQCLEAN_HQC128_CLEAN_vect_mul   # -- Begin function PQCLEAN_HQC128_CLEAN_vect_mul
	.p2align	4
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
	.p2align	4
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
	.p2align	4                               # -- Begin function karatsuba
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
	mov	rbx, rdi
	cmp	rcx, 1
	jne	.LBB1_4
# %bb.1:
	mov	qword ptr [rsp + 72], rbx       # 8-byte Spill
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	r8, 1152921504606846975
	mov	qword ptr [rsp + 64], rax       # 8-byte Spill
	and	r8, rax
	lea	rsi, [r8 + r8]
	mov	rdi, rsi
	xor	rdi, r8
	lea	r11, [4*r8]
	mov	rbx, r11
	xor	rbx, r8
	lea	r9, [rdi + rdi]
	mov	r15, r9
	xor	r15, r8
	lea	r12, [8*r8]
	mov	r14, r12
	xor	r14, r8
	lea	rbp, [rbx + rbx]
	mov	qword ptr [rsp + 152], rbp      # 8-byte Spill
	xor	rbp, r8
	lea	r13, [4*rdi]
	mov	qword ptr [rsp + 160], r13      # 8-byte Spill
	xor	r13, r8
	lea	rax, [r15 + r15]
	mov	qword ptr [rsp + 168], rax      # 8-byte Spill
	xor	rax, r8
	mov	qword ptr [rsp + 176], rax      # 8-byte Spill
	mov	qword ptr [rsp], rcx            # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	edx, 0
	cmove	rdx, r8
	cmp	rcx, 2
	mov	r10d, 0
	mov	qword ptr [rsp + 16], rsi       # 8-byte Spill
	cmove	r10, rsi
	xor	r10, rdx
	mov	qword ptr [rsp + 144], r10      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 32], rdi       # 8-byte Spill
	cmove	rdx, rdi
	mov	qword ptr [rsp + 136], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 8], r11        # 8-byte Spill
	cmove	rdx, r11
	mov	qword ptr [rsp + 104], rdx      # 8-byte Spill
	cmp	rcx, 5
	mov	edx, 0
	mov	qword ptr [rsp + 56], rbx       # 8-byte Spill
	cmove	rdx, rbx
	mov	qword ptr [rsp + 112], rdx      # 8-byte Spill
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 24], r9        # 8-byte Spill
	cmove	rdx, r9
	mov	qword ptr [rsp + 120], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 48], r15       # 8-byte Spill
	cmove	rdx, r15
	mov	qword ptr [rsp + 128], rdx      # 8-byte Spill
	cmp	rcx, 8
	mov	esi, 0
	mov	qword ptr [rsp + 80], r12       # 8-byte Spill
	cmove	rsi, r12
	cmp	rcx, 9
	mov	r11d, 0
	mov	qword ptr [rsp + 40], r14       # 8-byte Spill
	cmove	r11, r14
	cmp	rcx, 10
	mov	edi, 0
	mov	rdx, qword ptr [rsp + 152]      # 8-byte Reload
	mov	r12, rdx
	cmove	rdi, rdx
	mov	qword ptr [rsp + 96], rdi       # 8-byte Spill
	cmp	rcx, 11
	mov	r14d, 0
	mov	r10, rbp
	cmove	r14, rbp
	cmp	rcx, 12
	mov	edx, 0
	mov	rdi, qword ptr [rsp + 160]      # 8-byte Reload
	mov	rbp, rdi
	cmove	rdx, rdi
	cmp	rcx, 13
	mov	r15d, 0
	mov	r9, r13
	cmove	r15, r13
	cmp	rcx, 14
	mov	ebx, 0
	mov	rdi, qword ptr [rsp + 168]      # 8-byte Reload
	mov	r13, rdi
	cmove	rbx, rdi
	mov	qword ptr [rsp + 88], rbx       # 8-byte Spill
	cmp	rcx, 15
	mov	ecx, 0
	mov	rbx, qword ptr [rsp + 176]      # 8-byte Reload
	mov	rdi, rbx
	cmove	rcx, rbx
	xor	rsi, qword ptr [rsp + 104]      # 8-byte Folded Reload
	xor	rsi, qword ptr [rsp + 144]      # 8-byte Folded Reload
	mov	rbx, qword ptr [rsp + 112]      # 8-byte Reload
	xor	rbx, qword ptr [rsp + 136]      # 8-byte Folded Reload
	xor	rbx, rsi
	xor	r11, qword ptr [rsp + 120]      # 8-byte Folded Reload
	xor	r11, rbx
	xor	rdx, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 128]      # 8-byte Folded Reload
	xor	rdx, r11
	xor	r15, r14
	xor	r15, qword ptr [rsp + 88]       # 8-byte Folded Reload
	xor	r15, rdx
	xor	r15, rcx
	mov	edx, 60
	xor	r11d, r11d
	.p2align	4
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	rsi, qword ptr [rsp]            # 8-byte Reload
	mov	ecx, eax
	shr	rsi, cl
	and	esi, 15
	cmp	rsi, 1
	mov	ecx, 0
	cmove	rcx, r8
	cmp	rsi, 2
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 16]       # 8-byte Folded Reload
	xor	r14, rcx
	cmp	rsi, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 32]       # 8-byte Folded Reload
	cmp	rsi, 4
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 8]        # 8-byte Folded Reload
	xor	rbx, rcx
	xor	rbx, r14
	cmp	rsi, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 56]       # 8-byte Folded Reload
	cmp	rsi, 6
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 24]       # 8-byte Folded Reload
	xor	r14, rcx
	cmp	rsi, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 48]       # 8-byte Folded Reload
	xor	rcx, r14
	xor	rcx, rbx
	mov	ebx, 0
	cmp	rsi, 8
	cmove	rbx, qword ptr [rsp + 80]       # 8-byte Folded Reload
	mov	r14d, 0
	cmp	rsi, 9
	cmove	r14, qword ptr [rsp + 40]       # 8-byte Folded Reload
	xor	r14, rbx
	cmp	rsi, 10
	mov	ebx, 0
	cmove	rbx, r12
	xor	rbx, r14
	cmp	rsi, 11
	mov	r14d, 0
	cmove	r14, r10
	xor	r14, rbx
	xor	r14, rcx
	mov	ecx, 0
	cmp	rsi, 12
	cmove	rcx, rbp
	mov	ebx, 0
	cmp	rsi, 13
	cmove	rbx, r9
	xor	rbx, rcx
	cmp	rsi, 14
	mov	ecx, 0
	cmove	rcx, r13
	xor	rcx, rbx
	cmp	rsi, 15
	mov	esi, 0
	cmove	rsi, rdi
	xor	rsi, rcx
	xor	rsi, r14
	mov	rbx, rsi
	mov	ecx, eax
	shl	rbx, cl
	mov	ecx, edx
	shr	rsi, cl
	xor	r15, rbx
	xor	r11, rsi
	add	rdx, -4
	cmp	rax, 60
	jb	.LBB1_2
# %bb.3:
	mov	r9, qword ptr [rsp + 64]        # 8-byte Reload
	lea	rax, [8*r9]
	sar	rax, 63
	lea	rcx, [4*r9]
	sar	rcx, 63
	lea	rdx, [r9 + r9]
	sar	rdx, 63
	sar	r9, 63
	mov	r10, qword ptr [rsp]            # 8-byte Reload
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
	xor	rdx, r15
	shr	r10
	and	r10, r9
	xor	r10, rax
	xor	r10, rsi
	xor	r10, r11
	mov	rax, qword ptr [rsp + 72]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r10
	jmp	.LBB1_58
.LBB1_4:
	mov	rax, rcx
	shr	rax
	mov	qword ptr [rsp + 56], rax       # 8-byte Spill
	lea	rbp, [rcx + 1]
	mov	qword ptr [rsp + 72], rcx       # 8-byte Spill
	mov	r14, rbp
	shr	r14
	lea	rax, [r8 + 8*r14]
	mov	qword ptr [rsp + 32], rax       # 8-byte Spill
	mov	eax, ebp
	and	eax, 1022
	mov	qword ptr [rsp + 48], rax       # 8-byte Spill
	mov	eax, eax
	lea	rax, [rbx + 8*rax]
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	mov	r12, r14
	shl	r12, 5
	add	r12, r8
	lea	rax, [rsi + 8*r14]
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
	lea	r15, [rdx + 8*r14]
	mov	rdi, rbx
	mov	qword ptr [rsp + 40], rdx       # 8-byte Spill
	mov	rcx, r14
	mov	qword ptr [rsp], r8             # 8-byte Spill
	mov	r8, r12
	mov	r13, rsi
	call	karatsuba
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	qword ptr [rsp + 64], r15       # 8-byte Spill
	mov	rdx, r15
	mov	r15, qword ptr [rsp + 56]       # 8-byte Reload
	mov	rcx, r15
	mov	qword ptr [rsp + 80], r12       # 8-byte Spill
	mov	r8, r12
	call	karatsuba
	mov	r9, r13
	mov	r13, qword ptr [rsp]            # 8-byte Reload
	mov	rax, qword ptr [rsp + 72]       # 8-byte Reload
	mov	rdi, rax
	cmp	rax, 48
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	mov	qword ptr [rsp + 24], r9        # 8-byte Spill
	jae	.LBB1_6
# %bb.5:
	xor	eax, eax
	mov	r12, rdi
	mov	r14, qword ptr [rsp + 40]       # 8-byte Reload
	jmp	.LBB1_11
.LBB1_6:
	lea	rcx, [8*r14]
	mov	rax, r13
	sub	rax, r9
	cmp	rax, 16
	setb	dl
	sub	rax, rcx
	cmp	rax, 16
	setb	al
	mov	r14, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rsi, r14
	sub	rsi, r13
	cmp	rsi, 16
	setb	sil
	or	sil, dl
	or	sil, al
	mov	rax, qword ptr [rsp + 64]       # 8-byte Reload
	sub	rax, r13
	cmp	rax, 16
	setb	al
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	mov	rdx, r8
	sub	rdx, r9
	cmp	rdx, 16
	setb	dl
	or	dl, al
	or	dl, sil
	mov	rax, r8
	sub	rax, r14
	cmp	rax, 16
	setb	al
	mov	rsi, r13
	sub	rsi, r14
	cmp	rsi, 16
	setb	sil
	or	sil, al
	or	sil, dl
	test	sil, 1
	je	.LBB1_8
# %bb.7:
	xor	eax, eax
	mov	r12, rdi
	jmp	.LBB1_11
.LBB1_8:
	mov	eax, r15d
	and	eax, 254
	lea	rdx, [r14 + rcx]
	lea	rsi, [r9 + rcx]
	add	rcx, r13
	mov	r12, rdi
	lea	rdi, [4*rdi]
	and	rdi, -16
	xor	r8d, r8d
	.p2align	4
.LBB1_9:                                # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r9 + r8]
	movups	xmm1, xmmword ptr [rsi + r8]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r13 + r8], xmm1
	movups	xmm0, xmmword ptr [r14 + r8]
	movups	xmm1, xmmword ptr [rdx + r8]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rcx + r8], xmm1
	add	r8, 16
	cmp	rdi, r8
	jne	.LBB1_9
# %bb.10:
	cmp	r15, rax
	je	.LBB1_16
.LBB1_11:
	mov	rcx, rax
	or	rcx, 1
	test	r12b, 2
	je	.LBB1_13
# %bb.12:
	lea	edx, [8*rax]
	add	rax, qword ptr [rsp + 8]        # 8-byte Folded Reload
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rax]
	xor	rsi, qword ptr [rdi + rdx]
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	qword ptr [rdi + rdx], rsi
	mov	rax, qword ptr [r14 + 8*rax]
	xor	rax, qword ptr [r14 + rdx]
	mov	rsi, qword ptr [rsp + 32]       # 8-byte Reload
	mov	qword ptr [rsi + rdx], rax
	mov	rax, rcx
.LBB1_13:
	cmp	r15, rcx
	je	.LBB1_16
# %bb.14:
	mov	rcx, r15
	sub	rcx, rax
	lea	r9d, [8*rax]
	mov	r8, qword ptr [rsp + 8]         # 8-byte Reload
	lea	rdx, [r9 + 8*r8]
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	add	rdx, rdi
	add	rdx, 8
	lea	rsi, [r14 + r9]
	add	rsi, 8
	add	rdi, r9
	add	rdi, 8
	add	rax, r8
	lea	r8, [r14 + 8*rax]
	add	r8, 8
	mov	r10, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rax, [r10 + 8*rax]
	add	rax, 8
	add	r9, r10
	add	r9, 8
	xor	r10d, r10d
	.p2align	4
.LBB1_15:                               # =>This Inner Loop Header: Depth=1
	mov	r11, qword ptr [rax + 8*r10 - 8]
	xor	r11, qword ptr [r9 + 8*r10 - 8]
	mov	qword ptr [rdi + 8*r10 - 8], r11
	mov	r11, qword ptr [r8 + 8*r10 - 8]
	xor	r11, qword ptr [rsi + 8*r10 - 8]
	mov	qword ptr [rdx + 8*r10 - 8], r11
	mov	r11, qword ptr [rax + 8*r10]
	xor	r11, qword ptr [r9 + 8*r10]
	mov	qword ptr [rdi + 8*r10], r11
	mov	r11, qword ptr [r8 + 8*r10]
	xor	r11, qword ptr [rsi + 8*r10]
	mov	qword ptr [rdx + 8*r10], r11
	add	r10, 2
	cmp	rcx, r10
	jne	.LBB1_15
.LBB1_16:
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rdx, qword ptr [rsp + 32]       # 8-byte Reload
	lea	r13, [rdx + 8*rcx]
	cmp	r15, rcx
	mov	rsi, qword ptr [rsp]            # 8-byte Reload
	jae	.LBB1_18
# %bb.17:
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*r15]
	mov	qword ptr [rsi + 8*r15], rax
	mov	rax, qword ptr [r14 + 8*r15]
	mov	qword ptr [rdx + 8*r15], rax
.LBB1_18:
	mov	rdi, r13
	mov	r15, qword ptr [rsp + 80]       # 8-byte Reload
	mov	r8, r15
	mov	r14, rcx
	call	karatsuba
	cmp	r12, 9
	jae	.LBB1_20
# %bb.19:
	xor	eax, eax
	mov	r9, qword ptr [rsp]             # 8-byte Reload
	mov	r10, r14
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	jmp	.LBB1_25
.LBB1_20:
	mov	rcx, r14
	shl	rcx, 4
	lea	rax, [rbx + rcx]
	cmp	r13, rax
	setb	al
	cmp	rbx, r15
	setb	dl
	test	al, dl
	mov	r10, r14
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	je	.LBB1_22
# %bb.21:
	xor	eax, eax
	mov	r9, qword ptr [rsp]             # 8-byte Reload
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	jmp	.LBB1_25
.LBB1_22:
	mov	eax, ebp
	and	eax, 1020
	mov	r9, qword ptr [rsp]             # 8-byte Reload
	add	rcx, r9
	add	rcx, 16
	lea	rdx, [8*rbp]
	and	rdx, -32
	xor	esi, esi
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	.p2align	4
.LBB1_23:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rcx + rsi - 16]
	movups	xmm1, xmmword ptr [rcx + rsi]
	movups	xmm2, xmmword ptr [rbx + rsi]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rbx + rsi + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rcx + rsi - 16], xmm2
	movups	xmmword ptr [rcx + rsi], xmm0
	add	rsi, 32
	cmp	rdx, rsi
	jne	.LBB1_23
# %bb.24:
	cmp	r11d, eax
	je	.LBB1_31
.LBB1_25:
	mov	rdx, rbp
	mov	rcx, rax
	and	rdx, 2
	je	.LBB1_28
# %bb.26:
	mov	rcx, rax
	.p2align	4
.LBB1_27:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbx + 8*rcx]
	xor	qword ptr [r13 + 8*rcx], rsi
	inc	rcx
	dec	rdx
	jne	.LBB1_27
.LBB1_28:
	sub	rax, r11
	cmp	rax, -4
	ja	.LBB1_31
# %bb.29:
	mov	rax, r10
	shl	rax, 4
	add	rax, r9
	add	rax, 24
	.p2align	4
.LBB1_30:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rbx + 8*rcx]
	xor	qword ptr [rax + 8*rcx - 24], rdx
	mov	rdx, qword ptr [rbx + 8*rcx + 8]
	xor	qword ptr [rax + 8*rcx - 16], rdx
	mov	rdx, qword ptr [rbx + 8*rcx + 16]
	xor	qword ptr [rax + 8*rcx - 8], rdx
	mov	rdx, qword ptr [rbx + 8*rcx + 24]
	xor	qword ptr [rax + 8*rcx], rdx
	add	rcx, 4
	cmp	r11, rcx
	jne	.LBB1_30
.LBB1_31:
	mov	eax, r12d
	and	eax, 510
	cmp	r12, 10
	jb	.LBB1_32
# %bb.33:
	mov	rdx, qword ptr [rsp + 56]       # 8-byte Reload
	add	rdx, r10
	shl	rdx, 4
	lea	rcx, [r9 + rdx]
	add	rdx, rbx
	cmp	r13, rdx
	setb	dl
	cmp	r14, rcx
	setb	cl
	test	dl, cl
	je	.LBB1_35
.LBB1_32:
	xor	ecx, ecx
.LBB1_38:
	mov	rsi, r12
	mov	rdx, rcx
	and	rsi, 2
	je	.LBB1_41
# %bb.39:
	mov	rdx, rcx
	.p2align	4
.LBB1_40:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r14 + 8*rdx]
	xor	qword ptr [r13 + 8*rdx], rdi
	inc	rdx
	dec	rsi
	jne	.LBB1_40
.LBB1_41:
	sub	rcx, rax
	cmp	rcx, -4
	ja	.LBB1_44
# %bb.42:
	mov	rsi, r10
	shl	rsi, 4
	lea	rcx, [rbx + rsi]
	add	rcx, 24
	add	rsi, r9
	add	rsi, 24
	.p2align	4
.LBB1_43:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [rcx + 8*rdx - 24]
	xor	qword ptr [rsi + 8*rdx - 24], rdi
	mov	rdi, qword ptr [rcx + 8*rdx - 16]
	xor	qword ptr [rsi + 8*rdx - 16], rdi
	mov	rdi, qword ptr [rcx + 8*rdx - 8]
	xor	qword ptr [rsi + 8*rdx - 8], rdi
	mov	rdi, qword ptr [rcx + 8*rdx]
	xor	qword ptr [rsi + 8*rdx], rdi
	add	rdx, 4
	cmp	rax, rdx
	jne	.LBB1_43
	jmp	.LBB1_44
.LBB1_35:
	mov	ecx, r12d
	and	ecx, 508
	mov	rsi, r10
	shl	rsi, 4
	lea	rdx, [r9 + rsi]
	add	rdx, 16
	add	rsi, rbx
	add	rsi, 16
	lea	rdi, [8*r12]
	and	rdi, -32
	xor	r8d, r8d
	.p2align	4
.LBB1_36:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + r8 - 16]
	movups	xmm1, xmmword ptr [rdx + r8]
	movups	xmm2, xmmword ptr [rsi + r8 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsi + r8]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + r8 - 16], xmm2
	movups	xmmword ptr [rdx + r8], xmm0
	add	r8, 32
	cmp	rdi, r8
	jne	.LBB1_36
# %bb.37:
	cmp	eax, ecx
	jne	.LBB1_38
.LBB1_44:
	lea	rax, [rbx + 8*r10]
	cmp	r12, 9
	jb	.LBB1_45
# %bb.46:
	cmp	rax, r15
	jae	.LBB1_49
# %bb.47:
	lea	rcx, [r10 + 2*r10]
	lea	rcx, [rbx + 8*rcx]
	cmp	r13, rcx
	jae	.LBB1_49
.LBB1_45:
	xor	ecx, ecx
.LBB1_52:
	mov	rdx, rcx
	and	rbp, 2
	je	.LBB1_55
# %bb.53:
	mov	rdx, rcx
	.p2align	4
.LBB1_54:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [r13 + 8*rdx]
	xor	qword ptr [rax + 8*rdx], rsi
	inc	rdx
	dec	rbp
	jne	.LBB1_54
.LBB1_55:
	sub	rcx, r11
	cmp	rcx, -4
	ja	.LBB1_58
# %bb.56:
	lea	rax, [rbx + 8*r10]
	add	rax, 24
	shl	r10, 4
	lea	rcx, [r10 + r9]
	add	rcx, 24
	.p2align	4
.LBB1_57:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rcx + 8*rdx - 24]
	xor	qword ptr [rax + 8*rdx - 24], rsi
	mov	rsi, qword ptr [rcx + 8*rdx - 16]
	xor	qword ptr [rax + 8*rdx - 16], rsi
	mov	rsi, qword ptr [rcx + 8*rdx - 8]
	xor	qword ptr [rax + 8*rdx - 8], rsi
	mov	rsi, qword ptr [rcx + 8*rdx]
	xor	qword ptr [rax + 8*rdx], rsi
	add	rdx, 4
	cmp	r11, rdx
	jne	.LBB1_57
	jmp	.LBB1_58
.LBB1_49:
	mov	ecx, ebp
	and	ecx, 1020
	lea	rdx, [rbx + 8*r10]
	add	rdx, 16
	mov	rsi, r10
	shl	rsi, 4
	add	rsi, r9
	add	rsi, 16
	lea	rdi, [8*rbp]
	and	rdi, -32
	xor	r8d, r8d
	.p2align	4
.LBB1_50:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + r8 - 16]
	movups	xmm1, xmmword ptr [rdx + r8]
	movups	xmm2, xmmword ptr [rsi + r8 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsi + r8]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + r8 - 16], xmm2
	movups	xmmword ptr [rdx + r8], xmm0
	add	r8, 32
	cmp	rdi, r8
	jne	.LBB1_50
# %bb.51:
	cmp	r11d, ecx
	jne	.LBB1_52
.LBB1_58:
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
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 20.1.8 (++20250708063551+0c9f909b7976-1~exp1~20250708183702.136)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
