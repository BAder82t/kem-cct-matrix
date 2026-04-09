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
	cmp	rcx, 1
	mov	qword ptr [rsp + 88], rdi       # 8-byte Spill
	jne	.LBB1_4
# %bb.1:
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	rbp, 1152921504606846975
	mov	qword ptr [rsp + 168], rax      # 8-byte Spill
	and	rbp, rax
	mov	r9, rbp
	add	r9, rbp
	mov	r8, r9
	xor	r8, rbp
	lea	r10, [4*rbp]
	mov	rdi, r10
	xor	rdi, rbp
	lea	r11, [r8 + r8]
	mov	rbx, r11
	xor	rbx, rbp
	lea	r13, [8*rbp]
	mov	r14, r13
	xor	r14, rbp
	lea	r15, [rdi + rdi]
	mov	qword ptr [rsp + 8], r15        # 8-byte Spill
	xor	r15, rbp
	lea	r12, [4*r8]
	mov	qword ptr [rsp + 144], r12      # 8-byte Spill
	xor	r12, rbp
	lea	rax, [rbx + rbx]
	mov	qword ptr [rsp + 152], rax      # 8-byte Spill
	xor	rax, rbp
	mov	qword ptr [rsp + 160], rax      # 8-byte Spill
	mov	qword ptr [rsp + 16], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	esi, 0
	cmove	rsi, rbp
	cmp	rcx, 2
	mov	edx, 0
	mov	qword ptr [rsp + 40], r9        # 8-byte Spill
	cmove	rdx, r9
	xor	rdx, rsi
	mov	qword ptr [rsp + 136], rdx      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 32], r8        # 8-byte Spill
	cmove	rdx, r8
	mov	qword ptr [rsp + 128], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 24], r10       # 8-byte Spill
	cmove	rdx, r10
	mov	qword ptr [rsp + 104], rdx      # 8-byte Spill
	cmp	rcx, 5
	mov	edx, 0
	mov	qword ptr [rsp + 80], rdi       # 8-byte Spill
	cmove	rdx, rdi
	mov	qword ptr [rsp + 112], rdx      # 8-byte Spill
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 72], r11       # 8-byte Spill
	cmove	rdx, r11
	mov	qword ptr [rsp + 120], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 64], rbx       # 8-byte Spill
	cmove	rdx, rbx
	mov	qword ptr [rsp + 96], rdx       # 8-byte Spill
	cmp	rcx, 8
	mov	esi, 0
	mov	qword ptr [rsp + 56], r13       # 8-byte Spill
	cmove	rsi, r13
	cmp	rcx, 9
	mov	r10d, 0
	mov	qword ptr [rsp + 48], r14       # 8-byte Spill
	cmove	r10, r14
	cmp	rcx, 10
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 8]        # 8-byte Folded Reload
	cmp	rcx, 11
	mov	r14d, 0
	mov	qword ptr [rsp + 176], r15      # 8-byte Spill
	cmove	r14, r15
	cmp	rcx, 12
	mov	edx, 0
	mov	rdi, qword ptr [rsp + 144]      # 8-byte Reload
	mov	r9, rdi
	cmove	rdx, rdi
	cmp	rcx, 13
	mov	r11d, 0
	mov	r13, r12
	cmove	r11, r12
	cmp	rcx, 14
	mov	r15d, 0
	mov	rdi, qword ptr [rsp + 152]      # 8-byte Reload
	mov	r12, rdi
	cmove	r15, rdi
	cmp	rcx, 15
	mov	ecx, 0
	mov	rdi, qword ptr [rsp + 160]      # 8-byte Reload
	mov	r8, rdi
	cmove	rcx, rdi
	xor	rsi, qword ptr [rsp + 104]      # 8-byte Folded Reload
	xor	rsi, qword ptr [rsp + 136]      # 8-byte Folded Reload
	mov	rdi, qword ptr [rsp + 112]      # 8-byte Reload
	xor	rdi, qword ptr [rsp + 128]      # 8-byte Folded Reload
	xor	rdi, rsi
	xor	r10, qword ptr [rsp + 120]      # 8-byte Folded Reload
	xor	r10, rdi
	xor	rdx, rbx
	xor	rdx, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	rdx, r10
	xor	r11, r14
	xor	r11, r15
	xor	r11, rdx
	xor	r11, rcx
	mov	edx, 60
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	rsi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	ecx, eax
	shr	rsi, cl
	and	esi, 15
	cmp	rsi, 1
	mov	ecx, 0
	cmove	rcx, rbp
	cmp	rsi, 2
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 40]       # 8-byte Folded Reload
	xor	r14, rcx
	cmp	rsi, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 32]       # 8-byte Folded Reload
	cmp	rsi, 4
	mov	r15d, 0
	cmove	r15, qword ptr [rsp + 24]       # 8-byte Folded Reload
	xor	r15, rcx
	xor	r15, r14
	cmp	rsi, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 80]       # 8-byte Folded Reload
	cmp	rsi, 6
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 72]       # 8-byte Folded Reload
	xor	rbx, rcx
	cmp	rsi, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 64]       # 8-byte Folded Reload
	xor	rcx, rbx
	xor	rcx, r15
	mov	ebx, 0
	cmp	rsi, 8
	cmove	rbx, qword ptr [rsp + 56]       # 8-byte Folded Reload
	mov	edi, 0
	cmp	rsi, 9
	cmove	rdi, qword ptr [rsp + 48]       # 8-byte Folded Reload
	xor	rdi, rbx
	cmp	rsi, 10
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 8]        # 8-byte Folded Reload
	xor	rbx, rdi
	cmp	rsi, 11
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 176]      # 8-byte Folded Reload
	xor	rdi, rbx
	xor	rdi, rcx
	mov	ecx, 0
	cmp	rsi, 12
	cmove	rcx, r9
	mov	ebx, 0
	cmp	rsi, 13
	cmove	rbx, r13
	xor	rbx, rcx
	cmp	rsi, 14
	mov	ecx, 0
	cmove	rcx, r12
	xor	rcx, rbx
	cmp	rsi, 15
	mov	esi, 0
	cmove	rsi, r8
	xor	rsi, rcx
	xor	rsi, rdi
	mov	rdi, rsi
	mov	ecx, eax
	shl	rdi, cl
	mov	ecx, edx
	shr	rsi, cl
	xor	r11, rdi
	xor	r10, rsi
	add	rdx, -4
	cmp	rax, 60
	jb	.LBB1_2
# %bb.3:
	mov	rbx, qword ptr [rsp + 168]      # 8-byte Reload
	lea	rdx, [8*rbx]
	sar	rdx, 63
	lea	rsi, [4*rbx]
	sar	rsi, 63
	lea	rdi, [rbx + rbx]
	sar	rdi, 63
	sar	rbx, 63
	mov	rcx, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rax, rcx
	shl	rax, 60
	and	rax, rdx
	mov	r8, rcx
	shr	r8, 4
	and	r8, rdx
	mov	rdx, rcx
	shl	rdx, 61
	and	rdx, rsi
	mov	rbp, rcx
	shr	rbp, 3
	and	rbp, rsi
	mov	rsi, rcx
	shl	rsi, 62
	and	rsi, rdi
	xor	rsi, rdx
	mov	rdx, rcx
	shr	rdx, 2
	and	rdx, rdi
	xor	rdx, rbp
	mov	rdi, rcx
	shl	rdi, 63
	and	rdi, rbx
	xor	rdi, rax
	xor	rdi, rsi
	xor	rdi, r11
	shr	rcx
	and	rcx, rbx
	xor	rcx, r8
	xor	rcx, rdx
	xor	rcx, r10
	mov	rax, qword ptr [rsp + 88]       # 8-byte Reload
	mov	qword ptr [rax], rdi
	mov	qword ptr [rax + 8], rcx
	jmp	.LBB1_80
.LBB1_4:
	mov	r15, rcx
	shr	r15
	lea	r13, [rcx + 1]
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
	mov	r12, r13
	shr	r12
	lea	rax, [r8 + 8*r12]
	mov	qword ptr [rsp + 56], rax       # 8-byte Spill
	mov	qword ptr [rsp + 48], r13       # 8-byte Spill
	and	r13, -2
	mov	qword ptr [rsp + 64], r13       # 8-byte Spill
	lea	rbx, [rdi + 8*r13]
	mov	rbp, r12
	shl	rbp, 5
	mov	qword ptr [rsp + 16], r8        # 8-byte Spill
	add	rbp, r8
	lea	r14, [rsi + 8*r12]
	lea	r13, [rdx + 8*r12]
	mov	qword ptr [rsp + 24], rsi       # 8-byte Spill
	mov	qword ptr [rsp + 32], rdx       # 8-byte Spill
	mov	rcx, r12
	mov	r8, rbp
	call	karatsuba
	mov	qword ptr [rsp + 72], rbx       # 8-byte Spill
	mov	rdi, rbx
	mov	rbx, r14
	mov	rsi, r14
	mov	r14, r13
	mov	rdx, r13
	mov	qword ptr [rsp + 40], r15       # 8-byte Spill
	mov	rcx, r15
	mov	r15, qword ptr [rsp + 56]       # 8-byte Reload
	mov	qword ptr [rsp + 80], rbp       # 8-byte Spill
	mov	r8, rbp
	call	karatsuba
	mov	rcx, r12
	mov	r12, qword ptr [rsp + 8]        # 8-byte Reload
	test	r12, r12
	je	.LBB1_35
# %bb.5:
	cmp	r12, 100
	jae	.LBB1_12
# %bb.6:
	xor	r9d, r9d
.LBB1_7:
	mov	rax, r9
	or	rax, 1
	test	r12b, 2
	je	.LBB1_9
# %bb.8:
	lea	rdi, [r9 + rcx]
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdi]
	xor	rdx, qword ptr [rsi + 8*r9]
	mov	rsi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	qword ptr [rsi + 8*r9], rdx
	mov	rsi, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdi]
	xor	rdx, qword ptr [rsi + 8*r9]
	mov	qword ptr [r15 + 8*r9], rdx
	mov	r9, rax
.LBB1_9:
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rdx, rax
	je	.LBB1_35
# %bb.10:
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	sub	r8, r9
	lea	rax, [8*rcx]
	lea	rax, [rax + 8*r9]
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	lea	r10, [rdx + rax]
	add	r10, 8
	mov	rsi, qword ptr [rsp + 32]       # 8-byte Reload
	lea	r11, [rsi + 8*r9 + 8]
	lea	rdi, [rdx + 8*r9 + 8]
	lea	rax, [r9 + rcx]
	lea	rbx, [rsi + 8*rax + 8]
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rax, [rdx + 8*rax]
	add	rax, 8
	lea	rbp, [rdx + 8*r9]
	add	rbp, 8
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_11:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rax + 8*rsi - 8]
	xor	rdx, qword ptr [rbp + 8*rsi - 8]
	mov	qword ptr [rdi + 8*rsi - 8], rdx
	mov	rdx, qword ptr [rbx + 8*rsi - 8]
	xor	rdx, qword ptr [r11 + 8*rsi - 8]
	mov	qword ptr [r10 + 8*rsi - 8], rdx
	mov	rdx, qword ptr [rax + 8*rsi]
	xor	rdx, qword ptr [rbp + 8*rsi]
	mov	qword ptr [rdi + 8*rsi], rdx
	mov	rdx, qword ptr [rbx + 8*rsi]
	xor	rdx, qword ptr [r11 + 8*rsi]
	mov	qword ptr [r10 + 8*rsi], rdx
	add	rsi, 2
	cmp	r8, rsi
	jne	.LBB1_11
	jmp	.LBB1_35
.LBB1_12:
	mov	r8, r15
	sub	r8, rbx
	xor	r9d, r9d
	cmp	r8, 16
	jb	.LBB1_94
# %bb.13:
	mov	r12, r15
	mov	r13, qword ptr [rsp + 24]       # 8-byte Reload
	sub	r12, r13
	cmp	r12, 16
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	jb	.LBB1_94
# %bb.14:
	mov	r11, r15
	sub	r11, r14
	cmp	r11, 16
	jb	.LBB1_94
# %bb.15:
	mov	rdi, r15
	sub	rdi, r10
	cmp	rdi, 16
	jb	.LBB1_94
# %bb.16:
	mov	rax, rdx
	sub	rax, rbx
	cmp	rax, 16
	jb	.LBB1_94
# %bb.17:
	mov	rbp, rdx
	sub	rbp, r13
	cmp	rbp, 16
	jb	.LBB1_94
# %bb.18:
	sub	r14, rdx
	cmp	r14, 16
	jb	.LBB1_94
# %bb.19:
	mov	rbx, r10
	sub	rbx, rdx
	cmp	rbx, 16
	jb	.LBB1_94
# %bb.20:
	lea	r10, [8*rcx]
	cmp	r10, 16
	jb	.LBB1_94
# %bb.21:
	cmp	rbp, 16
	jb	.LBB1_94
# %bb.22:
	cmp	rax, 16
	jb	.LBB1_94
# %bb.23:
	cmp	rbx, 16
	jb	.LBB1_94
# %bb.24:
	cmp	r14, 16
	jb	.LBB1_94
# %bb.25:
	cmp	r12, 16
	jb	.LBB1_94
# %bb.26:
	cmp	r8, 16
	mov	r12, qword ptr [rsp + 8]        # 8-byte Reload
	jb	.LBB1_7
# %bb.27:
	cmp	rdi, 16
	jb	.LBB1_7
# %bb.28:
	cmp	r11, 16
	jb	.LBB1_7
# %bb.29:
	mov	r11, qword ptr [rsp + 40]       # 8-byte Reload
	mov	r9, r11
	and	r9, -2
	lea	rax, [r9 - 2]
	mov	r8, rax
	shr	r8
	inc	r8
	test	rax, rax
	je	.LBB1_81
# %bb.30:
	mov	rsi, r8
	and	rsi, -2
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	lea	rdi, [rax + r10]
	add	rdi, 16
	mov	rbp, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rdx, [rbp + r10 + 16]
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	lea	rbx, [r14 + r10]
	add	rbx, 16
	mov	r10, rax
	xor	eax, eax
	.p2align	4, 0x90
.LBB1_31:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rbp + 8*rax]
	movups	xmm1, xmmword ptr [rdx + 8*rax - 16]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r14 + 8*rax], xmm1
	movups	xmm0, xmmword ptr [r10 + 8*rax]
	movups	xmm1, xmmword ptr [rdi + 8*rax - 16]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rbx + 8*rax - 16], xmm1
	movups	xmm0, xmmword ptr [rbp + 8*rax + 16]
	movups	xmm1, xmmword ptr [rdx + 8*rax]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r14 + 8*rax + 16], xmm1
	movups	xmm0, xmmword ptr [r10 + 8*rax + 16]
	movups	xmm1, xmmword ptr [rdi + 8*rax]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rbx + 8*rax], xmm1
	add	rax, 4
	add	rsi, -2
	jne	.LBB1_31
# %bb.32:
	test	r8b, 1
	je	.LBB1_34
.LBB1_33:
	movups	xmm0, xmmword ptr [rbp + 8*rax]
	lea	rdx, [rax + rcx]
	movups	xmm1, xmmword ptr [rbp + 8*rdx]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r14 + 8*rax], xmm1
	movups	xmm0, xmmword ptr [r10 + 8*rax]
	movups	xmm1, xmmword ptr [r10 + 8*rdx]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r15 + 8*rax], xmm1
.LBB1_34:
	cmp	r11, r9
	jne	.LBB1_7
.LBB1_35:
	lea	r12, [r15 + 8*rcx]
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rdx, rcx
	mov	rsi, qword ptr [rsp + 16]       # 8-byte Reload
	jae	.LBB1_37
# %bb.36:
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rdx]
	mov	qword ptr [rsi + 8*rdx], rax
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rdx]
	mov	qword ptr [r15 + 8*rdx], rax
.LBB1_37:
	mov	rdi, r12
	mov	rdx, r15
	mov	rbx, rcx
	mov	r14, qword ptr [rsp + 80]       # 8-byte Reload
	mov	r8, r14
	call	karatsuba
	mov	r8, qword ptr [rsp + 16]        # 8-byte Reload
	mov	r11, qword ptr [rsp + 64]       # 8-byte Reload
	test	r11, r11
	mov	rbp, qword ptr [rsp + 88]       # 8-byte Reload
	mov	r9, qword ptr [rsp + 72]        # 8-byte Reload
	je	.LBB1_52
# %bb.38:
	cmp	r11, 10
	jb	.LBB1_39
# %bb.40:
	mov	rdx, rbx
	shl	rdx, 4
	lea	rax, [rdx + rbp]
	cmp	r12, rax
	jae	.LBB1_43
# %bb.41:
	cmp	r14, rbp
	jbe	.LBB1_43
.LBB1_39:
	xor	eax, eax
.LBB1_46:
	mov	edx, r11d
	sub	edx, eax
	mov	rcx, rax
	not	rcx
	add	rcx, r11
	and	rdx, 3
	je	.LBB1_49
# %bb.47:
	shl	rdx, 3
	.p2align	4, 0x90
.LBB1_48:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbp + 8*rax]
	xor	qword ptr [r12 + 8*rax], rsi
	inc	rax
	add	rdx, -8
	jne	.LBB1_48
.LBB1_49:
	cmp	rcx, 3
	jb	.LBB1_52
# %bb.50:
	mov	rcx, rbx
	shl	rcx, 4
	add	rcx, r8
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_51:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rbp + 8*rax]
	xor	qword ptr [rcx + 8*rax - 24], rdx
	mov	rdx, qword ptr [rbp + 8*rax + 8]
	xor	qword ptr [rcx + 8*rax - 16], rdx
	mov	rdx, qword ptr [rbp + 8*rax + 16]
	xor	qword ptr [rcx + 8*rax - 8], rdx
	mov	rdx, qword ptr [rbp + 8*rax + 24]
	xor	qword ptr [rcx + 8*rax], rdx
	add	rax, 4
	cmp	r11, rax
	jne	.LBB1_51
	jmp	.LBB1_52
.LBB1_43:
	mov	rcx, qword ptr [rsp + 48]       # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 2
	mov	rax, r11
	sub	rax, rcx
	add	rdx, r8
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_44:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + 8*rsi - 16]
	movups	xmm1, xmmword ptr [rdx + 8*rsi]
	movups	xmm2, xmmword ptr [rbp + 8*rsi]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rbp + 8*rsi + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + 8*rsi - 16], xmm2
	movups	xmmword ptr [rdx + 8*rsi], xmm0
	add	rsi, 4
	cmp	rax, rsi
	jne	.LBB1_44
# %bb.45:
	test	rcx, rcx
	jne	.LBB1_46
.LBB1_52:
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
	and	rax, -2
	je	.LBB1_66
# %bb.53:
	cmp	rax, 10
	jb	.LBB1_54
# %bb.55:
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	add	rdx, rbx
	shl	rdx, 4
	lea	rcx, [rdx + rbp]
	cmp	r12, rcx
	jae	.LBB1_58
# %bb.56:
	add	rdx, r8
	cmp	r9, rdx
	jae	.LBB1_58
.LBB1_54:
	xor	ecx, ecx
.LBB1_61:
	mov	esi, eax
	sub	esi, ecx
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	and	rsi, 3
	je	.LBB1_63
	.p2align	4, 0x90
.LBB1_62:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r9 + 8*rcx]
	xor	qword ptr [r12 + 8*rcx], rdi
	inc	rcx
	dec	rsi
	jne	.LBB1_62
.LBB1_63:
	cmp	rdx, 3
	jb	.LBB1_66
# %bb.64:
	mov	rsi, rbx
	shl	rsi, 4
	lea	rdx, [rsi + rbp]
	add	rdx, 24
	add	rsi, r8
	add	rsi, 24
	.p2align	4, 0x90
.LBB1_65:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_65
	jmp	.LBB1_66
.LBB1_58:
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	and	edx, 2
	mov	rcx, rax
	mov	r10, rdx
	sub	rcx, rdx
	mov	rsi, rbx
	shl	rsi, 4
	lea	rdx, [r8 + rsi]
	add	rdx, 16
	add	rsi, rbp
	add	rsi, 16
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_59:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_59
# %bb.60:
	test	r10, r10
	jne	.LBB1_61
.LBB1_66:
	test	r11, r11
	je	.LBB1_80
# %bb.67:
	cmp	r11, 10
	jb	.LBB1_68
# %bb.69:
	lea	rax, [8*rbx]
	add	rax, rbp
	cmp	rax, r14
	jae	.LBB1_72
# %bb.70:
	lea	rax, [rbx + 2*rbx]
	lea	rax, [8*rax]
	add	rax, rbp
	cmp	r12, rax
	jae	.LBB1_72
.LBB1_68:
	xor	eax, eax
.LBB1_75:
	lea	rcx, [rax + 1]
	test	al, 1
	je	.LBB1_77
# %bb.76:
	mov	rdx, qword ptr [r12 + 8*rax]
	add	rax, rbx
	xor	qword ptr [rbp + 8*rax], rdx
	mov	rax, rcx
.LBB1_77:
	cmp	r11, rcx
	je	.LBB1_80
# %bb.78:
	lea	rcx, [8*rbx + 8]
	add	rcx, rbp
	shl	rbx, 4
	lea	rdx, [rbx + r8]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_79:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rdx + 8*rax - 8]
	xor	qword ptr [rcx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rdx + 8*rax]
	xor	qword ptr [rcx + 8*rax], rsi
	add	rax, 2
	cmp	r11, rax
	jne	.LBB1_79
	jmp	.LBB1_80
.LBB1_72:
	mov	rcx, qword ptr [rsp + 48]       # 8-byte Reload
	and	ecx, 2
	mov	rax, r11
	mov	rdi, rcx
	sub	rax, rcx
	lea	rcx, [8*rbx + 16]
	add	rcx, rbp
	mov	rdx, rbx
	shl	rdx, 4
	add	rdx, r8
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_73:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_73
# %bb.74:
	test	rdi, rdi
	jne	.LBB1_75
.LBB1_80:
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
.LBB1_81:
	.cfi_def_cfa_offset 240
	xor	eax, eax
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rbp, qword ptr [rsp + 24]       # 8-byte Reload
	test	r8b, 1
	jne	.LBB1_33
	jmp	.LBB1_34
.LBB1_94:
	mov	r12, qword ptr [rsp + 8]        # 8-byte Reload
	jmp	.LBB1_7
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 15.0.7"
	.section	".note.GNU-stack","",@progbits
	.addrsig
