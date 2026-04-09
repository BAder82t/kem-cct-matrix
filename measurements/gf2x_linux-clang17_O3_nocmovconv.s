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
	mov	rbx, rcx
	.p2align	4, 0x90
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	cmp	rbx, 1
	mov	qword ptr [rsp + 88], rdi       # 8-byte Spill
	je	.LBB1_10
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	mov	r12, r8
	mov	r9, rbx
	mov	r15, rbx
	shr	r15
	lea	r14, [rbx + 1]
	mov	rbx, r14
	shr	rbx
	lea	rcx, [r8 + 8*rbx]
	mov	qword ptr [rsp + 104], rcx      # 8-byte Spill
	lea	rcx, [rcx + 8*rbx]
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
	mov	qword ptr [rsp + 80], r14       # 8-byte Spill
	and	r14, -2
	lea	rcx, [rdi + 8*r14]
	mov	qword ptr [rsp + 56], rcx       # 8-byte Spill
	mov	r13, rbx
	shl	r13, 5
	add	r13, r8
	lea	rbp, [rsi + 8*rbx]
	lea	rcx, [rdx + 8*rbx]
	mov	qword ptr [rsp + 96], rcx       # 8-byte Spill
	mov	rcx, rbx
	mov	qword ptr [rsp + 40], rdx       # 8-byte Spill
	mov	r8, r13
	mov	qword ptr [rsp + 48], r9        # 8-byte Spill
	mov	qword ptr [rsp + 24], rsi       # 8-byte Spill
	call	karatsuba
	mov	rdi, qword ptr [rsp + 56]       # 8-byte Reload
	mov	qword ptr [rsp + 72], rbp       # 8-byte Spill
	mov	rsi, rbp
	mov	rbp, qword ptr [rsp + 96]       # 8-byte Reload
	mov	rdx, rbp
	mov	rcx, r15
	mov	r8, r13
	call	karatsuba
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	r8, r13
	mov	rdx, qword ptr [rsp + 104]      # 8-byte Reload
	mov	rax, qword ptr [rsp + 48]       # 8-byte Reload
	mov	rsi, r12
	test	rax, rax
	je	.LBB1_1
# %bb.3:
	mov	r10, qword ptr [rsp + 72]       # 8-byte Reload
	mov	qword ptr [rsp + 32], r15       # 8-byte Spill
	mov	rcx, rbx
	mov	r15, qword ptr [rsp + 80]       # 8-byte Reload
	mov	qword ptr [rsp + 16], r14       # 8-byte Spill
	cmp	rax, 100
	mov	qword ptr [rsp + 64], r8        # 8-byte Spill
	jae	.LBB1_13
# %bb.4:
	mov	rbp, rdx
	xor	eax, eax
	mov	r13, r12
	mov	rbx, qword ptr [rsp + 16]       # 8-byte Reload
	mov	r14, r15
	mov	r12, rcx
	mov	r15, rdi
.LBB1_5:
	mov	rcx, rax
	or	rcx, 1
	test	byte ptr [rsp + 48], 2          # 1-byte Folded Reload
	je	.LBB1_7
# %bb.6:
	lea	rdx, [rax + r12]
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rdx]
	xor	rsi, qword ptr [rdi + 8*rax]
	mov	qword ptr [r13 + 8*rax], rsi
	mov	rsi, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdx]
	xor	rdx, qword ptr [rsi + 8*rax]
	mov	qword ptr [rbp + 8*rax], rdx
	mov	rax, rcx
.LBB1_7:
	mov	rdx, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rdx, rcx
	je	.LBB1_33
# %bb.8:
	mov	rcx, qword ptr [rsp + 32]       # 8-byte Reload
	sub	rcx, rax
	lea	rdx, [8*rax + 8]
	add	rdx, r13
	mov	r9, r14
	shr	r9
	lea	rsi, [rdx + 8*r9]
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	lea	rdi, [r8 + 8*rax]
	add	rdi, 8
	add	r9, rax
	lea	r8, [r8 + 8*r9]
	add	r8, 8
	mov	r10, qword ptr [rsp + 24]       # 8-byte Reload
	lea	r9, [r10 + 8*r9]
	add	r9, 8
	lea	rax, [r10 + 8*rax]
	add	rax, 8
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_9:                                # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_9
	jmp	.LBB1_33
.LBB1_10:
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	r8, 1152921504606846975
	mov	qword ptr [rsp + 32], rax       # 8-byte Spill
	and	r8, rax
	lea	rsi, [r8 + r8]
	mov	r10, rsi
	xor	r10, r8
	lea	r15, [4*r8]
	mov	r11, r15
	xor	r11, r8
	lea	r9, [r10 + r10]
	mov	r14, r9
	xor	r14, r8
	lea	rbx, [8*r8]
	mov	qword ptr [rsp + 56], rbx       # 8-byte Spill
	xor	rbx, r8
	lea	rdi, [r11 + r11]
	mov	qword ptr [rsp + 176], rdi      # 8-byte Spill
	xor	rdi, r8
	lea	r12, [4*r10]
	mov	qword ptr [rsp + 16], r12       # 8-byte Spill
	xor	r12, r8
	lea	rbp, [r14 + r14]
	mov	rax, rbp
	xor	rax, r8
	mov	qword ptr [rsp + 64], rax       # 8-byte Spill
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	edx, 0
	cmove	rdx, r8
	cmp	rcx, 2
	mov	r13d, 0
	mov	qword ptr [rsp + 8], rsi        # 8-byte Spill
	cmove	r13, rsi
	xor	r13, rdx
	mov	qword ptr [rsp + 168], r13      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 104], r10      # 8-byte Spill
	cmove	rdx, r10
	mov	qword ptr [rsp + 160], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 96], r15       # 8-byte Spill
	cmove	rdx, r15
	mov	qword ptr [rsp + 128], rdx      # 8-byte Spill
	cmp	rcx, 5
	mov	edx, 0
	mov	qword ptr [rsp + 24], r11       # 8-byte Spill
	cmove	rdx, r11
	mov	qword ptr [rsp + 136], rdx      # 8-byte Spill
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 40], r9        # 8-byte Spill
	cmove	rdx, r9
	mov	qword ptr [rsp + 144], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 80], r14       # 8-byte Spill
	cmove	rdx, r14
	mov	qword ptr [rsp + 152], rdx      # 8-byte Spill
	cmp	rcx, 8
	mov	esi, 0
	cmove	rsi, qword ptr [rsp + 56]       # 8-byte Folded Reload
	cmp	rcx, 9
	mov	r11d, 0
	mov	qword ptr [rsp + 72], rbx       # 8-byte Spill
	cmove	r11, rbx
	cmp	rcx, 10
	mov	r9d, 0
	mov	rdx, qword ptr [rsp + 176]      # 8-byte Reload
	mov	r15, rdx
	cmove	r9, rdx
	mov	qword ptr [rsp + 120], r9       # 8-byte Spill
	cmp	rcx, 11
	mov	ebx, 0
	mov	r13, rdi
	cmove	rbx, rdi
	cmp	rcx, 12
	mov	edx, 0
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	r10, rdi
	cmove	rdx, rdi
	cmp	rcx, 13
	mov	r14d, 0
	mov	r9, r12
	cmove	r14, r12
	cmp	rcx, 14
	mov	edi, 0
	mov	r12, rbp
	cmove	rdi, rbp
	mov	qword ptr [rsp + 112], rdi      # 8-byte Spill
	cmp	rcx, 15
	mov	ecx, 0
	mov	rdi, qword ptr [rsp + 64]       # 8-byte Reload
	mov	rbp, rdi
	cmove	rcx, rdi
	xor	rsi, qword ptr [rsp + 128]      # 8-byte Folded Reload
	xor	rsi, qword ptr [rsp + 168]      # 8-byte Folded Reload
	mov	rdi, qword ptr [rsp + 136]      # 8-byte Reload
	xor	rdi, qword ptr [rsp + 160]      # 8-byte Folded Reload
	xor	rdi, rsi
	xor	r11, qword ptr [rsp + 144]      # 8-byte Folded Reload
	xor	r11, rdi
	xor	rdx, qword ptr [rsp + 120]      # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 152]      # 8-byte Folded Reload
	xor	rdx, r11
	xor	r14, rbx
	xor	r14, qword ptr [rsp + 112]      # 8-byte Folded Reload
	xor	r14, rdx
	xor	r14, rcx
	mov	edx, 60
	xor	r11d, r11d
	.p2align	4, 0x90
.LBB1_11:                               # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	rsi, qword ptr [rsp + 48]       # 8-byte Reload
	mov	ecx, eax
	shr	rsi, cl
	and	esi, 15
	cmp	rsi, 1
	mov	ecx, 0
	cmove	rcx, r8
	cmp	rsi, 2
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 8]        # 8-byte Folded Reload
	xor	rbx, rcx
	cmp	rsi, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 104]      # 8-byte Folded Reload
	cmp	rsi, 4
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	rdi, rcx
	xor	rdi, rbx
	cmp	rsi, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	rsi, 6
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 40]       # 8-byte Folded Reload
	xor	rbx, rcx
	cmp	rsi, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 80]       # 8-byte Folded Reload
	xor	rcx, rbx
	xor	rcx, rdi
	mov	edi, 0
	cmp	rsi, 8
	cmove	rdi, qword ptr [rsp + 56]       # 8-byte Folded Reload
	mov	ebx, 0
	cmp	rsi, 9
	cmove	rbx, qword ptr [rsp + 72]       # 8-byte Folded Reload
	xor	rbx, rdi
	cmp	rsi, 10
	mov	edi, 0
	cmove	rdi, r15
	xor	rdi, rbx
	cmp	rsi, 11
	mov	ebx, 0
	cmove	rbx, r13
	xor	rbx, rdi
	xor	rbx, rcx
	mov	ecx, 0
	cmp	rsi, 12
	cmove	rcx, r10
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
	jb	.LBB1_11
# %bb.12:
	mov	r9, qword ptr [rsp + 32]        # 8-byte Reload
	lea	rax, [8*r9]
	sar	rax, 63
	lea	rcx, [4*r9]
	sar	rcx, 63
	lea	rdx, [r9 + r9]
	sar	rdx, 63
	sar	r9, 63
	mov	r10, qword ptr [rsp + 48]       # 8-byte Reload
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
	jmp	.LBB1_79
.LBB1_13:
	mov	r13, r12
	mov	r12, rcx
	lea	rcx, [8*rcx]
	add	rcx, r13
	mov	r14, rcx
	sub	r14, r10
	xor	eax, eax
	cmp	r14, 16
	jb	.LBB1_83
# %bb.14:
	mov	rbx, rcx
	sub	rbx, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	rbx, 16
	jb	.LBB1_83
# %bb.15:
	mov	rdi, rcx
	sub	rdi, rbp
	cmp	rdi, 16
	jb	.LBB1_83
# %bb.16:
	mov	r11, qword ptr [rsp + 40]       # 8-byte Reload
	sub	rcx, r11
	cmp	rcx, 16
	jb	.LBB1_83
# %bb.17:
	mov	rsi, rbp
	mov	rbp, rdx
	mov	r9, r13
	sub	r9, r10
	cmp	r9, 16
	jb	.LBB1_81
# %bb.18:
	mov	r10, r13
	sub	r10, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	r10, 16
	jb	.LBB1_81
# %bb.19:
	sub	rsi, r13
	cmp	rsi, 16
	jb	.LBB1_81
# %bb.20:
	sub	r11, r13
	cmp	r11, 16
	jb	.LBB1_81
# %bb.21:
	mov	rdx, rsi
	lea	rsi, [8*r12]
	cmp	rsi, 16
	jb	.LBB1_81
# %bb.22:
	cmp	r10, 16
	jb	.LBB1_81
# %bb.23:
	cmp	r9, 16
	jb	.LBB1_81
# %bb.24:
	cmp	r11, 16
	jb	.LBB1_81
# %bb.25:
	cmp	rdx, 16
	jb	.LBB1_81
# %bb.26:
	cmp	rbx, 16
	mov	rbx, qword ptr [rsp + 16]       # 8-byte Reload
	jb	.LBB1_82
# %bb.27:
	cmp	r14, 16
	jb	.LBB1_82
# %bb.28:
	cmp	rcx, 16
	mov	r14, r15
	jb	.LBB1_80
# %bb.29:
	cmp	rdi, 16
	mov	r15, qword ptr [rsp + 8]        # 8-byte Reload
	jb	.LBB1_5
# %bb.30:
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rax, r10
	and	rax, -2
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	lea	rcx, [r8 + rsi]
	mov	r9, qword ptr [rsp + 24]        # 8-byte Reload
	lea	rdx, [r9 + rsi]
	add	rsi, r13
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_31:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r9 + 8*rdi]
	movups	xmm1, xmmword ptr [rdx + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r13 + 8*rdi], xmm1
	movups	xmm0, xmmword ptr [r8 + 8*rdi]
	movups	xmm1, xmmword ptr [rcx + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rsi + 8*rdi], xmm1
	add	rdi, 2
	cmp	rax, rdi
	jne	.LBB1_31
# %bb.32:
	cmp	r10, rax
	jne	.LBB1_5
.LBB1_33:
	mov	rcx, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rcx, r12
	jae	.LBB1_35
# %bb.34:
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r13 + 8*rcx], rax
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [rbp + 8*rcx], rax
	mov	rdi, r15
	mov	rsi, r13
	mov	rdx, rbp
	mov	rcx, r12
	mov	r8, qword ptr [rsp + 64]        # 8-byte Reload
	call	karatsuba
	mov	r10, qword ptr [rsp + 88]       # 8-byte Reload
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	jmp	.LBB1_36
.LBB1_35:
	mov	rdi, r15
	mov	rsi, r13
	mov	rdx, rbp
	mov	rcx, r12
	mov	r8, qword ptr [rsp + 64]        # 8-byte Reload
	call	karatsuba
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	test	r11, r11
	mov	r10, qword ptr [rsp + 88]       # 8-byte Reload
	je	.LBB1_79
.LBB1_36:
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	rax, 10
	jae	.LBB1_38
# %bb.37:
	xor	ecx, ecx
	mov	r9, qword ptr [rsp + 56]        # 8-byte Reload
	jmp	.LBB1_44
.LBB1_38:
	lea	rcx, [r10 + 8*rax]
	cmp	r15, rcx
	mov	r9, qword ptr [rsp + 56]        # 8-byte Reload
	jae	.LBB1_41
# %bb.39:
	mov	rcx, r12
	shl	rcx, 4
	lea	rcx, [rcx + 8*rax]
	add	rcx, r13
	cmp	rcx, r10
	jbe	.LBB1_41
# %bb.40:
	xor	ecx, ecx
	jmp	.LBB1_44
.LBB1_41:
	mov	rcx, rax
	and	rcx, -4
	lea	rdx, [8*r11 + 8]
	and	rdx, -16
	add	rdx, r13
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_42:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + 8*rsi - 16]
	movups	xmm1, xmmword ptr [rdx + 8*rsi]
	movups	xmm2, xmmword ptr [r10 + 8*rsi]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r10 + 8*rsi + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + 8*rsi - 16], xmm2
	movups	xmmword ptr [rdx + 8*rsi], xmm0
	add	rsi, 4
	cmp	rcx, rsi
	jne	.LBB1_42
# %bb.43:
	cmp	rax, rcx
	je	.LBB1_50
.LBB1_44:
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	mov	rsi, rax
	and	rsi, 3
	je	.LBB1_47
# %bb.45:
	lea	rdi, [8*r11 + 8]
	and	rdi, -16
	add	rdi, r13
	shl	rsi, 3
	.p2align	4, 0x90
.LBB1_46:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r10 + 8*rcx]
	xor	qword ptr [rdi + 8*rcx], r8
	inc	rcx
	add	rsi, -8
	jne	.LBB1_46
.LBB1_47:
	cmp	rdx, 3
	jb	.LBB1_50
# %bb.48:
	lea	rdx, [8*r11 + 8]
	and	rdx, -16
	add	rdx, r13
	add	rdx, 24
	.p2align	4, 0x90
.LBB1_49:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [r10 + 8*rcx]
	xor	qword ptr [rdx + 8*rcx - 24], rsi
	mov	rsi, qword ptr [r10 + 8*rcx + 8]
	xor	qword ptr [rdx + 8*rcx - 16], rsi
	mov	rsi, qword ptr [r10 + 8*rcx + 16]
	xor	qword ptr [rdx + 8*rcx - 8], rsi
	mov	rsi, qword ptr [r10 + 8*rcx + 24]
	xor	qword ptr [rdx + 8*rcx], rsi
	add	rcx, 4
	cmp	rax, rcx
	jne	.LBB1_49
.LBB1_50:
	test	r11, r11
	je	.LBB1_53
# %bb.51:
	mov	rax, r11
	and	rax, -2
	cmp	rax, 1
	adc	rax, 0
	cmp	rax, 10
	jb	.LBB1_52
# %bb.54:
	mov	rcx, r12
	shl	rcx, 4
	lea	rcx, [rcx + 8*rax]
	lea	rdx, [r10 + rcx]
	cmp	r15, rdx
	jae	.LBB1_57
# %bb.55:
	add	rcx, r13
	cmp	r9, rcx
	jae	.LBB1_57
.LBB1_52:
	xor	ecx, ecx
.LBB1_60:
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	mov	rsi, rax
	and	rsi, 3
	je	.LBB1_63
# %bb.61:
	lea	rdi, [8*r11 + 8]
	and	rdi, -16
	lea	r8, [r10 + rdi]
	add	rdi, r13
	.p2align	4, 0x90
.LBB1_62:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [r8 + 8*rcx]
	xor	qword ptr [rdi + 8*rcx], r9
	inc	rcx
	dec	rsi
	jne	.LBB1_62
.LBB1_63:
	cmp	rdx, 3
	jb	.LBB1_66
# %bb.64:
	lea	rsi, [8*r11 + 8]
	and	rsi, -16
	lea	rdx, [r10 + rsi]
	add	rdx, 24
	add	rsi, r13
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
.LBB1_53:
	xor	ebx, ebx
.LBB1_66:
	cmp	rbx, 1
	adc	rbx, 0
	cmp	rbx, 12
	jb	.LBB1_67
# %bb.68:
	lea	rax, [r10 + 8*r12]
	mov	rcx, r12
	shl	rcx, 4
	lea	rcx, [rcx + 8*rbx]
	add	rcx, r13
	cmp	rax, rcx
	jae	.LBB1_71
# %bb.69:
	lea	rax, [8*r12]
	lea	rax, [rax + 8*rbx]
	add	rax, r10
	cmp	r15, rax
	jae	.LBB1_71
.LBB1_67:
	xor	eax, eax
.LBB1_74:
	mov	rcx, rax
	or	rcx, 1
	test	bl, 1
	je	.LBB1_76
# %bb.75:
	add	r12, rax
	mov	rax, qword ptr [r15 + 8*rax]
	xor	qword ptr [r10 + 8*r12], rax
	mov	rax, rcx
.LBB1_76:
	cmp	rbx, rcx
	je	.LBB1_79
# %bb.77:
	shr	r14
	lea	rcx, [r10 + 8*r14]
	add	rcx, 8
	shl	r14, 4
	lea	rdx, [r14 + r13]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_78:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rdx + 8*rax - 8]
	xor	qword ptr [rcx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rdx + 8*rax]
	xor	qword ptr [rcx + 8*rax], rsi
	add	rax, 2
	cmp	rbx, rax
	jne	.LBB1_78
	jmp	.LBB1_79
.LBB1_71:
	mov	rax, rbx
	and	rax, -4
	mov	rdx, r14
	shr	rdx
	lea	rcx, [r10 + 8*rdx]
	add	rcx, 16
	shl	rdx, 4
	add	rdx, r13
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_72:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_72
# %bb.73:
	cmp	rbx, rax
	jne	.LBB1_74
.LBB1_79:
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
.LBB1_57:
	.cfi_def_cfa_offset 240
	mov	rcx, rax
	and	rcx, -4
	lea	rsi, [8*r11 + 8]
	and	rsi, -16
	lea	rdx, [rsi + r13]
	add	rdx, 16
	add	rsi, r10
	add	rsi, 16
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_58:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_58
# %bb.59:
	cmp	rax, rcx
	je	.LBB1_66
	jmp	.LBB1_60
.LBB1_80:
	mov	r15, qword ptr [rsp + 8]        # 8-byte Reload
	jmp	.LBB1_5
.LBB1_83:
	mov	rbp, rdx
.LBB1_81:
	mov	rbx, qword ptr [rsp + 16]       # 8-byte Reload
.LBB1_82:
	mov	r14, r15
	mov	r15, qword ptr [rsp + 8]        # 8-byte Reload
	jmp	.LBB1_5
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 17.0.6 (++20231208085813+6009708b4367-1~exp1~20231208085906.81)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
