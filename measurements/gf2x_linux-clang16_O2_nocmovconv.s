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
	movq	xmm0, qword ptr [rsp + 2208]    # xmm0 = mem[0],zero
	pshufd	xmm0, xmm0, 68                  # xmm0 = xmm0[0,1,0,1]
	mov	eax, 2
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm1, xmm0
	movups	xmm2, xmmword ptr [rsp + 8*rax + 2200]
	movups	xmm0, xmmword ptr [rsp + 8*rax + 2216]
	shufps	xmm1, xmm2, 78                  # xmm1 = xmm1[2,3],xmm2[0,1]
	movaps	xmm3, xmm2
	shufps	xmm3, xmm0, 78                  # xmm3 = xmm3[2,3],xmm0[0,1]
	psrlq	xmm1, 5
	psrlq	xmm3, 5
	psllq	xmm2, 59
	movaps	xmm4, xmm0
	psllq	xmm4, 59
	pxor	xmm1, xmmword ptr [rsp + 8*rax - 16]
	pxor	xmm1, xmm2
	pxor	xmm3, xmmword ptr [rsp + 8*rax]
	pxor	xmm3, xmm4
	movdqu	xmmword ptr [rbx + 8*rax - 16], xmm1
	movdqu	xmmword ptr [rbx + 8*rax], xmm3
	add	rax, 4
	cmp	rax, 278
	jne	.LBB0_1
# %bb.2:
	pshufd	xmm0, xmm0, 238                 # xmm0 = xmm0[2,3,2,3]
	movq	rax, xmm0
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
	mov	rbx, rdi
	cmp	rcx, 1
	jne	.LBB1_4
# %bb.1:
	mov	qword ptr [rsp + 64], rbx       # 8-byte Spill
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	r8, 1152921504606846975
	mov	qword ptr [rsp + 56], rax       # 8-byte Spill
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
	lea	r14, [8*r8]
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	xor	r14, r8
	lea	rbp, [rbx + rbx]
	mov	r10, rbp
	xor	r10, r8
	lea	r13, [4*rdi]
	mov	qword ptr [rsp + 160], r13      # 8-byte Spill
	xor	r13, r8
	lea	rax, [r15 + r15]
	mov	qword ptr [rsp + 168], rax      # 8-byte Spill
	xor	rax, r8
	mov	qword ptr [rsp + 176], rax      # 8-byte Spill
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	edx, 0
	cmove	rdx, r8
	cmp	rcx, 2
	mov	r12d, 0
	mov	qword ptr [rsp + 48], rsi       # 8-byte Spill
	cmove	r12, rsi
	xor	r12, rdx
	mov	qword ptr [rsp + 152], r12      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 40], rdi       # 8-byte Spill
	cmove	rdx, rdi
	mov	qword ptr [rsp + 144], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 16], r11       # 8-byte Spill
	cmove	rdx, r11
	mov	qword ptr [rsp + 112], rdx      # 8-byte Spill
	cmp	rcx, 5
	mov	edx, 0
	mov	qword ptr [rsp + 32], rbx       # 8-byte Spill
	cmove	rdx, rbx
	mov	qword ptr [rsp + 120], rdx      # 8-byte Spill
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 88], r9        # 8-byte Spill
	cmove	rdx, r9
	mov	qword ptr [rsp + 128], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 80], r15       # 8-byte Spill
	cmove	rdx, r15
	mov	qword ptr [rsp + 136], rdx      # 8-byte Spill
	cmp	rcx, 8
	mov	esi, 0
	cmove	rsi, qword ptr [rsp + 8]        # 8-byte Folded Reload
	cmp	rcx, 9
	mov	r11d, 0
	mov	qword ptr [rsp + 72], r14       # 8-byte Spill
	cmove	r11, r14
	cmp	rcx, 10
	mov	edx, 0
	mov	r12, rbp
	cmove	rdx, rbp
	mov	qword ptr [rsp + 104], rdx      # 8-byte Spill
	cmp	rcx, 11
	mov	r14d, 0
	mov	rbp, r10
	cmove	r14, r10
	cmp	rcx, 12
	mov	edx, 0
	mov	rdi, qword ptr [rsp + 160]      # 8-byte Reload
	mov	r10, rdi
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
	mov	qword ptr [rsp + 96], rbx       # 8-byte Spill
	cmp	rcx, 15
	mov	ecx, 0
	mov	rbx, qword ptr [rsp + 176]      # 8-byte Reload
	mov	rdi, rbx
	cmove	rcx, rbx
	xor	rsi, qword ptr [rsp + 112]      # 8-byte Folded Reload
	xor	rsi, qword ptr [rsp + 152]      # 8-byte Folded Reload
	mov	rbx, qword ptr [rsp + 120]      # 8-byte Reload
	xor	rbx, qword ptr [rsp + 144]      # 8-byte Folded Reload
	xor	rbx, rsi
	xor	r11, qword ptr [rsp + 128]      # 8-byte Folded Reload
	xor	r11, rbx
	xor	rdx, qword ptr [rsp + 104]      # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 136]      # 8-byte Folded Reload
	xor	rdx, r11
	xor	r15, r14
	xor	r15, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	r15, rdx
	xor	r15, rcx
	mov	edx, 60
	xor	r11d, r11d
	.p2align	4, 0x90
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	ecx, eax
	shr	rsi, cl
	and	esi, 15
	cmp	rsi, 1
	mov	ecx, 0
	cmove	rcx, r8
	cmp	rsi, 2
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 48]       # 8-byte Folded Reload
	xor	r14, rcx
	cmp	rsi, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 40]       # 8-byte Folded Reload
	cmp	rsi, 4
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 16]       # 8-byte Folded Reload
	xor	rbx, rcx
	xor	rbx, r14
	cmp	rsi, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 32]       # 8-byte Folded Reload
	cmp	rsi, 6
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 88]       # 8-byte Folded Reload
	xor	r14, rcx
	cmp	rsi, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 80]       # 8-byte Folded Reload
	xor	rcx, r14
	xor	rcx, rbx
	mov	ebx, 0
	cmp	rsi, 8
	cmove	rbx, qword ptr [rsp + 8]        # 8-byte Folded Reload
	mov	r14d, 0
	cmp	rsi, 9
	cmove	r14, qword ptr [rsp + 72]       # 8-byte Folded Reload
	xor	r14, rbx
	cmp	rsi, 10
	mov	ebx, 0
	cmove	rbx, r12
	xor	rbx, r14
	cmp	rsi, 11
	mov	r14d, 0
	cmove	r14, rbp
	xor	r14, rbx
	xor	r14, rcx
	mov	ecx, 0
	cmp	rsi, 12
	cmove	rcx, r10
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
	mov	r9, qword ptr [rsp + 56]        # 8-byte Reload
	lea	rax, [8*r9]
	sar	rax, 63
	lea	rcx, [4*r9]
	sar	rcx, 63
	lea	rdx, [r9 + r9]
	sar	rdx, 63
	sar	r9, 63
	mov	r10, qword ptr [rsp + 24]       # 8-byte Reload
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
	mov	rax, qword ptr [rsp + 64]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r10
	jmp	.LBB1_77
.LBB1_4:
	mov	rax, rcx
	mov	r14, rcx
	shr	r14
	lea	r13, [rcx + 1]
	mov	rcx, r13
	shr	rcx
	lea	rdi, [r8 + 8*rcx]
	mov	qword ptr [rsp + 64], rdi       # 8-byte Spill
	mov	qword ptr [rsp + 56], r13       # 8-byte Spill
	and	r13, -2
	mov	qword ptr [rsp + 48], rax       # 8-byte Spill
	mov	qword ptr [rsp + 72], r13       # 8-byte Spill
	lea	r15, [rbx + 8*r13]
	mov	r12, rcx
	shl	r12, 5
	mov	qword ptr [rsp + 40], r8        # 8-byte Spill
	add	r12, r8
	lea	rbp, [rsi + 8*rcx]
	lea	r13, [rdx + 8*rcx]
	mov	rdi, rbx
	mov	qword ptr [rsp + 16], rsi       # 8-byte Spill
	mov	qword ptr [rsp + 32], rdx       # 8-byte Spill
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
	mov	r8, r12
	call	karatsuba
	mov	qword ptr [rsp + 80], r15       # 8-byte Spill
	mov	rdi, r15
	mov	rax, qword ptr [rsp + 48]       # 8-byte Reload
	mov	r15, rbp
	mov	rsi, rbp
	mov	rbp, r13
	mov	rdx, r13
	mov	r13, rax
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	mov	rcx, r14
	mov	r14, qword ptr [rsp + 64]       # 8-byte Reload
	mov	qword ptr [rsp + 88], r12       # 8-byte Spill
	mov	r8, r12
	call	karatsuba
	test	r13, r13
	je	.LBB1_32
# %bb.5:
	cmp	r13, 100
	jae	.LBB1_7
# %bb.6:
	xor	eax, eax
	jmp	.LBB1_27
.LBB1_7:
	mov	rcx, r14
	sub	rcx, r15
	xor	eax, eax
	cmp	rcx, 16
	jb	.LBB1_27
# %bb.8:
	mov	rdi, r14
	sub	rdi, qword ptr [rsp + 16]       # 8-byte Folded Reload
	cmp	rdi, 16
	mov	r11, qword ptr [rsp + 32]       # 8-byte Reload
	jb	.LBB1_27
# %bb.9:
	mov	rsi, r14
	sub	rsi, rbp
	cmp	rsi, 16
	jb	.LBB1_27
# %bb.10:
	mov	r8, r14
	sub	r8, r11
	cmp	r8, 16
	jb	.LBB1_27
# %bb.11:
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	mov	r9, rdx
	sub	r9, r15
	cmp	r9, 16
	jb	.LBB1_27
# %bb.12:
	mov	r10, rdx
	sub	r10, qword ptr [rsp + 16]       # 8-byte Folded Reload
	cmp	r10, 16
	jb	.LBB1_27
# %bb.13:
	sub	rbp, rdx
	cmp	rbp, 16
	jb	.LBB1_27
# %bb.14:
	sub	r11, rdx
	cmp	r11, 16
	jb	.LBB1_27
# %bb.15:
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rdx, [8*rdx]
	cmp	rdx, 16
	jb	.LBB1_27
# %bb.16:
	cmp	r10, 16
	jb	.LBB1_27
# %bb.17:
	cmp	r9, 16
	jb	.LBB1_27
# %bb.18:
	cmp	r11, 16
	jb	.LBB1_27
# %bb.19:
	cmp	rbp, 16
	jb	.LBB1_27
# %bb.20:
	cmp	rdi, 16
	jb	.LBB1_27
# %bb.21:
	cmp	rcx, 16
	jb	.LBB1_27
# %bb.22:
	cmp	r8, 16
	jb	.LBB1_27
# %bb.23:
	cmp	rsi, 16
	jb	.LBB1_27
# %bb.24:
	mov	r9, qword ptr [rsp + 8]         # 8-byte Reload
	mov	rax, r9
	and	rax, -2
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	lea	rcx, [r10 + rdx]
	mov	r11, qword ptr [rsp + 16]       # 8-byte Reload
	lea	rsi, [r11 + rdx]
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	add	rdx, r8
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_25:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r11 + 8*rdi]
	movups	xmm1, xmmword ptr [rsi + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r8 + 8*rdi], xmm1
	movups	xmm0, xmmword ptr [r10 + 8*rdi]
	movups	xmm1, xmmword ptr [rcx + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rdx + 8*rdi], xmm1
	add	rdi, 2
	cmp	rax, rdi
	jne	.LBB1_25
# %bb.26:
	cmp	r9, rax
	je	.LBB1_32
.LBB1_27:
	mov	rcx, rax
	or	rcx, 1
	test	r13b, 2
	je	.LBB1_29
# %bb.28:
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	add	rdx, rax
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rdx]
	xor	rsi, qword ptr [rdi + 8*rax]
	mov	rdi, qword ptr [rsp + 40]       # 8-byte Reload
	mov	qword ptr [rdi + 8*rax], rsi
	mov	rsi, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdx]
	xor	rdx, qword ptr [rsi + 8*rax]
	mov	qword ptr [r14 + 8*rax], rdx
	mov	rax, rcx
.LBB1_29:
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	cmp	rdx, rcx
	je	.LBB1_32
# %bb.30:
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	sub	rcx, rax
	mov	r8, qword ptr [rsp + 24]        # 8-byte Reload
	lea	rdx, [8*r8]
	lea	rdx, [rdx + 8*rax]
	mov	rdi, qword ptr [rsp + 40]       # 8-byte Reload
	lea	rdx, [rdi + rdx + 8]
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	lea	rsi, [r10 + 8*rax + 8]
	lea	rdi, [rdi + 8*rax + 8]
	lea	r9, [rax + r8]
	lea	r8, [r10 + 8*r9 + 8]
	mov	r10, qword ptr [rsp + 16]       # 8-byte Reload
	lea	r9, [r10 + 8*r9]
	add	r9, 8
	lea	rax, [r10 + 8*rax]
	add	rax, 8
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_31:                               # =>This Inner Loop Header: Depth=1
	mov	r11, qword ptr [r9 + 8*r10 - 8]
	xor	r11, qword ptr [rax + 8*r10 - 8]
	mov	qword ptr [rdi + 8*r10 - 8], r11
	mov	r11, qword ptr [r8 + 8*r10 - 8]
	xor	r11, qword ptr [rsi + 8*r10 - 8]
	mov	qword ptr [rdx + 8*r10 - 8], r11
	mov	r11, qword ptr [r9 + 8*r10]
	xor	r11, qword ptr [rax + 8*r10]
	mov	qword ptr [rdi + 8*r10], r11
	mov	r11, qword ptr [r8 + 8*r10]
	xor	r11, qword ptr [rsi + 8*r10]
	mov	qword ptr [rdx + 8*r10], r11
	add	r10, 2
	cmp	rcx, r10
	jne	.LBB1_31
.LBB1_32:
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	lea	r12, [r14 + 8*rax]
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	cmp	rcx, rax
	mov	r15, qword ptr [rsp + 40]       # 8-byte Reload
	jae	.LBB1_34
# %bb.33:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r15 + 8*rcx], rax
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r14 + 8*rcx], rax
.LBB1_34:
	mov	rdi, r12
	mov	rsi, r15
	mov	rdx, r14
	mov	r14, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rcx, r14
	mov	rbp, qword ptr [rsp + 88]       # 8-byte Reload
	mov	r8, rbp
	call	karatsuba
	mov	r10, qword ptr [rsp + 72]       # 8-byte Reload
	test	r10, r10
	mov	r8, qword ptr [rsp + 80]        # 8-byte Reload
	je	.LBB1_49
# %bb.35:
	cmp	r10, 10
	jb	.LBB1_36
# %bb.37:
	mov	rdx, r14
	shl	rdx, 4
	lea	rax, [rbx + rdx]
	cmp	r12, rax
	jae	.LBB1_40
# %bb.38:
	cmp	rbp, rbx
	jbe	.LBB1_40
.LBB1_36:
	xor	eax, eax
.LBB1_43:
	mov	edx, r10d
	sub	edx, eax
	mov	rcx, rax
	not	rcx
	add	rcx, r10
	and	rdx, 3
	je	.LBB1_46
# %bb.44:
	shl	rdx, 3
	.p2align	4, 0x90
.LBB1_45:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbx + 8*rax]
	xor	qword ptr [r12 + 8*rax], rsi
	inc	rax
	add	rdx, -8
	jne	.LBB1_45
.LBB1_46:
	cmp	rcx, 3
	jb	.LBB1_49
# %bb.47:
	mov	rcx, r14
	shl	rcx, 4
	add	rcx, r15
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_48:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rbx + 8*rax]
	xor	qword ptr [rcx + 8*rax - 24], rdx
	mov	rdx, qword ptr [rbx + 8*rax + 8]
	xor	qword ptr [rcx + 8*rax - 16], rdx
	mov	rdx, qword ptr [rbx + 8*rax + 16]
	xor	qword ptr [rcx + 8*rax - 8], rdx
	mov	rdx, qword ptr [rbx + 8*rax + 24]
	xor	qword ptr [rcx + 8*rax], rdx
	add	rax, 4
	cmp	r10, rax
	jne	.LBB1_48
	jmp	.LBB1_49
.LBB1_40:
	mov	rcx, qword ptr [rsp + 56]       # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 2
	mov	rax, r10
	sub	rax, rcx
	add	rdx, r15
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_41:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + 8*rsi - 16]
	movups	xmm1, xmmword ptr [rdx + 8*rsi]
	movups	xmm2, xmmword ptr [rbx + 8*rsi]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rbx + 8*rsi + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + 8*rsi - 16], xmm2
	movups	xmmword ptr [rdx + 8*rsi], xmm0
	add	rsi, 4
	cmp	rax, rsi
	jne	.LBB1_41
# %bb.42:
	test	rcx, rcx
	jne	.LBB1_43
.LBB1_49:
	mov	rax, qword ptr [rsp + 48]       # 8-byte Reload
	and	rax, -2
	je	.LBB1_63
# %bb.50:
	cmp	rax, 10
	jb	.LBB1_51
# %bb.52:
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	add	rdx, r14
	shl	rdx, 4
	lea	rcx, [rbx + rdx]
	cmp	r12, rcx
	jae	.LBB1_55
# %bb.53:
	add	rdx, r15
	cmp	r8, rdx
	jae	.LBB1_55
.LBB1_51:
	xor	ecx, ecx
.LBB1_58:
	mov	esi, eax
	sub	esi, ecx
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	and	rsi, 3
	je	.LBB1_60
	.p2align	4, 0x90
.LBB1_59:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r8 + 8*rcx]
	xor	qword ptr [r12 + 8*rcx], rdi
	inc	rcx
	dec	rsi
	jne	.LBB1_59
.LBB1_60:
	cmp	rdx, 3
	jb	.LBB1_63
# %bb.61:
	mov	rsi, r14
	shl	rsi, 4
	lea	rdx, [rbx + rsi]
	add	rdx, 24
	add	rsi, r15
	add	rsi, 24
	.p2align	4, 0x90
.LBB1_62:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [rdx + 8*rcx - 24]
	xor	qword ptr [rsi + 8*rcx - 24], rdi
	mov	rdi, qword ptr [rdx + 8*rcx - 16]
	xor	qword ptr [rsi + 8*rcx - 16], rdi
	mov	rdi, qword ptr [rdx + 8*rcx - 8]
	xor	qword ptr [rsi + 8*rcx - 8], rdi
	mov	rdi, qword ptr [rdx + 8*rcx]
	xor	qword ptr [rsi + 8*rcx], rdi
	add	rcx, 4
	cmp	rax, rcx
	jne	.LBB1_62
	jmp	.LBB1_63
.LBB1_55:
	mov	rdx, qword ptr [rsp + 48]       # 8-byte Reload
	and	edx, 2
	mov	rcx, rax
	mov	r9, rdx
	sub	rcx, rdx
	mov	rsi, r14
	shl	rsi, 4
	lea	rdx, [r15 + rsi]
	add	rdx, 16
	add	rsi, rbx
	add	rsi, 16
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_56:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + 8*rdi - 16]
	movups	xmm1, xmmword ptr [rdx + 8*rdi]
	movups	xmm2, xmmword ptr [rsi + 8*rdi - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsi + 8*rdi]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + 8*rdi - 16], xmm2
	movups	xmmword ptr [rdx + 8*rdi], xmm0
	add	rdi, 4
	cmp	rcx, rdi
	jne	.LBB1_56
# %bb.57:
	test	r9, r9
	jne	.LBB1_58
.LBB1_63:
	test	r10, r10
	je	.LBB1_77
# %bb.64:
	cmp	r10, 10
	jb	.LBB1_65
# %bb.66:
	lea	rax, [rbx + 8*r14]
	cmp	rax, rbp
	jae	.LBB1_69
# %bb.67:
	lea	rax, [r14 + 2*r14]
	lea	rax, [rbx + 8*rax]
	cmp	r12, rax
	jae	.LBB1_69
.LBB1_65:
	xor	eax, eax
.LBB1_72:
	lea	rcx, [rax + 1]
	test	al, 1
	je	.LBB1_74
# %bb.73:
	mov	rdx, qword ptr [r12 + 8*rax]
	add	rax, r14
	xor	qword ptr [rbx + 8*rax], rdx
	mov	rax, rcx
.LBB1_74:
	cmp	r10, rcx
	je	.LBB1_77
# %bb.75:
	lea	rcx, [rbx + 8*r14]
	add	rcx, 8
	shl	r14, 4
	lea	rdx, [r14 + r15]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_76:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rdx + 8*rax - 8]
	xor	qword ptr [rcx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rdx + 8*rax]
	xor	qword ptr [rcx + 8*rax], rsi
	add	rax, 2
	cmp	r10, rax
	jne	.LBB1_76
	jmp	.LBB1_77
.LBB1_69:
	mov	rcx, qword ptr [rsp + 56]       # 8-byte Reload
	and	ecx, 2
	mov	rax, r10
	mov	rdi, rcx
	sub	rax, rcx
	lea	rcx, [rbx + 8*r14]
	add	rcx, 16
	mov	rdx, r14
	shl	rdx, 4
	add	rdx, r15
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_70:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rcx + 8*rsi - 16]
	movups	xmm1, xmmword ptr [rcx + 8*rsi]
	movups	xmm2, xmmword ptr [rdx + 8*rsi - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rdx + 8*rsi]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rcx + 8*rsi - 16], xmm2
	movups	xmmword ptr [rcx + 8*rsi], xmm0
	add	rsi, 4
	cmp	rax, rsi
	jne	.LBB1_70
# %bb.71:
	test	rdi, rdi
	jne	.LBB1_72
.LBB1_77:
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
	.ident	"Debian clang version 16.0.6 (++20231112084702+7cbf1a259152-1~exp1~20231112084757.16)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
