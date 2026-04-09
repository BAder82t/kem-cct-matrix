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
	mov	r15, rdx
	mov	r12, rsi
	mov	rbx, rdi
	cmp	rcx, 1
	jne	.LBB1_4
# %bb.1:
	mov	qword ptr [rsp + 152], rbx      # 8-byte Spill
	mov	rcx, qword ptr [r12]
	mov	rax, qword ptr [r15]
	movabs	r12, 1152921504606846975
	mov	qword ptr [rsp + 144], rax      # 8-byte Spill
	and	r12, rax
	lea	r8, [r12 + r12]
	mov	rsi, r8
	xor	rsi, r12
	lea	r10, [4*r12]
	mov	rdi, r10
	xor	rdi, r12
	lea	r14, [rsi + rsi]
	mov	rbx, r14
	xor	rbx, r12
	lea	r15, [8*r12]
	mov	r11, r15
	xor	r11, r12
	lea	r9, [rdi + rdi]
	mov	qword ptr [rsp + 16], r9        # 8-byte Spill
	xor	r9, r12
	lea	r13, [4*rsi]
	mov	qword ptr [rsp + 120], r13      # 8-byte Spill
	xor	r13, r12
	lea	rax, [rbx + rbx]
	mov	qword ptr [rsp + 128], rax      # 8-byte Spill
	xor	rax, r12
	mov	qword ptr [rsp + 136], rax      # 8-byte Spill
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	edx, 0
	cmove	rdx, r12
	cmp	rcx, 2
	mov	ebp, 0
	mov	qword ptr [rsp + 40], r8        # 8-byte Spill
	cmove	rbp, r8
	xor	rbp, rdx
	mov	qword ptr [rsp + 112], rbp      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 64], rsi       # 8-byte Spill
	cmove	rdx, rsi
	mov	qword ptr [rsp + 104], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 8], r10        # 8-byte Spill
	cmove	rdx, r10
	mov	qword ptr [rsp + 80], rdx       # 8-byte Spill
	cmp	rcx, 5
	mov	ebp, 0
	mov	qword ptr [rsp + 56], rdi       # 8-byte Spill
	cmove	rbp, rdi
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 48], r14       # 8-byte Spill
	cmove	rdx, r14
	mov	qword ptr [rsp + 88], rdx       # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 32], rbx       # 8-byte Spill
	cmove	rdx, rbx
	mov	qword ptr [rsp + 96], rdx       # 8-byte Spill
	cmp	rcx, 8
	mov	esi, 0
	mov	qword ptr [rsp + 176], r15      # 8-byte Spill
	cmove	rsi, r15
	cmp	rcx, 9
	mov	r15d, 0
	mov	qword ptr [rsp + 168], r11      # 8-byte Spill
	cmove	r15, r11
	cmp	rcx, 10
	mov	edx, 0
	cmove	rdx, qword ptr [rsp + 16]       # 8-byte Folded Reload
	mov	qword ptr [rsp + 72], rdx       # 8-byte Spill
	cmp	rcx, 11
	mov	r11d, 0
	mov	qword ptr [rsp + 160], r9       # 8-byte Spill
	cmove	r11, r9
	cmp	rcx, 12
	mov	edx, 0
	mov	rdi, qword ptr [rsp + 120]      # 8-byte Reload
	mov	r14, rdi
	cmove	rdx, rdi
	cmp	rcx, 13
	mov	ebx, 0
	mov	rdi, r13
	cmove	rbx, r13
	cmp	rcx, 14
	mov	r9d, 0
	mov	rdi, qword ptr [rsp + 128]      # 8-byte Reload
	mov	r10, rdi
	cmove	r9, rdi
	cmp	rcx, 15
	mov	ecx, 0
	mov	rdi, qword ptr [rsp + 136]      # 8-byte Reload
	mov	r8, rdi
	cmove	rcx, rdi
	xor	rsi, qword ptr [rsp + 80]       # 8-byte Folded Reload
	xor	rsi, qword ptr [rsp + 112]      # 8-byte Folded Reload
	xor	rbp, qword ptr [rsp + 104]      # 8-byte Folded Reload
	xor	rbp, rsi
	xor	r15, qword ptr [rsp + 88]       # 8-byte Folded Reload
	xor	r15, rbp
	xor	rdx, qword ptr [rsp + 72]       # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	rdx, r15
	xor	rbx, r11
	xor	rbx, r9
	xor	rbx, rdx
	xor	rbx, rcx
	mov	edx, 60
	xor	r15d, r15d
	.p2align	4, 0x90
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	ecx, eax
	shr	rsi, cl
	and	esi, 15
	cmp	rsi, 1
	mov	ecx, 0
	cmove	rcx, r12
	cmp	rsi, 2
	mov	r11d, 0
	cmove	r11, qword ptr [rsp + 40]       # 8-byte Folded Reload
	xor	r11, rcx
	cmp	rsi, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 64]       # 8-byte Folded Reload
	cmp	rsi, 4
	mov	r9d, 0
	cmove	r9, qword ptr [rsp + 8]         # 8-byte Folded Reload
	xor	r9, rcx
	xor	r9, r11
	cmp	rsi, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 56]       # 8-byte Folded Reload
	cmp	rsi, 6
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 48]       # 8-byte Folded Reload
	xor	rdi, rcx
	cmp	rsi, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 32]       # 8-byte Folded Reload
	xor	rcx, rdi
	xor	rcx, r9
	cmp	rsi, 8
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 176]      # 8-byte Folded Reload
	cmp	rsi, 9
	mov	ebp, 0
	cmove	rbp, qword ptr [rsp + 168]      # 8-byte Folded Reload
	xor	rbp, rdi
	cmp	rsi, 10
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 16]       # 8-byte Folded Reload
	xor	rdi, rbp
	mov	ebp, 0
	cmp	rsi, 11
	cmove	rbp, qword ptr [rsp + 160]      # 8-byte Folded Reload
	xor	rbp, rdi
	xor	rbp, rcx
	cmp	rsi, 12
	mov	ecx, 0
	cmove	rcx, r14
	cmp	rsi, 13
	mov	edi, 0
	cmove	rdi, r13
	xor	rdi, rcx
	mov	ecx, 0
	cmp	rsi, 14
	cmove	rcx, r10
	xor	rcx, rdi
	cmp	rsi, 15
	mov	esi, 0
	cmove	rsi, r8
	xor	rsi, rcx
	xor	rsi, rbp
	mov	rdi, rsi
	mov	ecx, eax
	shl	rdi, cl
	mov	ecx, edx
	shr	rsi, cl
	xor	rbx, rdi
	xor	r15, rsi
	add	rdx, -4
	cmp	rax, 60
	jb	.LBB1_2
# %bb.3:
	mov	r8, qword ptr [rsp + 144]       # 8-byte Reload
	mov	rdx, r8
	shr	rdx, 60
	and	edx, 1
	neg	rdx
	mov	rsi, r8
	shr	rsi, 61
	and	esi, 1
	neg	rsi
	mov	rcx, r8
	shr	rcx, 62
	and	ecx, 1
	neg	rcx
	sar	r8, 63
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, rdi
	shl	rax, 60
	and	rax, rdx
	mov	r9, rdi
	shr	r9, 4
	and	r9, rdx
	mov	rdx, rdi
	shl	rdx, 61
	and	rdx, rsi
	mov	rbp, rdi
	shr	rbp, 3
	and	rbp, rsi
	mov	rsi, rdi
	shl	rsi, 62
	and	rsi, rcx
	xor	rsi, rdx
	mov	rdx, rdi
	shr	rdx, 2
	and	rdx, rcx
	xor	rdx, rbp
	mov	rcx, rdi
	shl	rcx, 63
	and	rcx, r8
	xor	rcx, rax
	xor	rcx, rsi
	xor	rcx, rbx
	shr	rdi
	and	rdi, r8
	xor	rdi, r9
	xor	rdi, rdx
	xor	rdi, r15
	mov	rax, qword ptr [rsp + 152]      # 8-byte Reload
	mov	qword ptr [rax], rcx
	mov	qword ptr [rax + 8], rdi
	jmp	.LBB1_56
.LBB1_4:
	mov	r9, r8
	mov	rax, rcx
	mov	r14, rcx
	shr	r14
	add	rcx, 1
	mov	r13, rcx
	shr	r13
	lea	rdx, [r8 + 8*r13]
	mov	qword ptr [rsp + 56], rdx       # 8-byte Spill
	mov	qword ptr [rsp + 32], rcx       # 8-byte Spill
	and	rcx, -2
	mov	qword ptr [rsp + 64], rcx       # 8-byte Spill
	lea	rcx, [rbx + 8*rcx]
	mov	qword ptr [rsp + 16], rcx       # 8-byte Spill
	mov	rbp, r13
	shl	rbp, 5
	add	rbp, r8
	lea	rcx, [r12 + 8*r13]
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
	lea	rcx, [r15 + 8*r13]
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
	mov	rdi, rbx
	mov	rsi, r12
	mov	rdx, r15
	mov	rcx, r13
	mov	r8, rbp
	mov	qword ptr [rsp + 24], r9        # 8-byte Spill
	mov	qword ptr [rsp + 40], rax       # 8-byte Spill
	call	karatsuba
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rdx, qword ptr [rsp + 48]       # 8-byte Reload
	mov	rcx, r14
	mov	qword ptr [rsp + 8], rbp        # 8-byte Spill
	mov	r8, rbp
	call	karatsuba
	mov	rdx, qword ptr [rsp + 56]       # 8-byte Reload
	mov	r10, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rcx, r13
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	test	r10, r10
	je	.LBB1_11
# %bb.5:
	mov	r8, rbx
	cmp	r14, 1
	jne	.LBB1_7
# %bb.6:
	xor	eax, eax
	jmp	.LBB1_9
.LBB1_7:
	mov	r9, r14
	and	r9, -2
	lea	r11, [r15 + 8*rcx]
	add	r11, 8
	lea	rbp, [r12 + 8*rcx]
	add	rbp, 8
	lea	rdi, [rsi + 8*rcx]
	add	rdi, 8
	xor	eax, eax
	.p2align	4, 0x90
.LBB1_8:                                # =>This Inner Loop Header: Depth=1
	mov	rbx, qword ptr [rbp + 8*rax - 8]
	xor	rbx, qword ptr [r12 + 8*rax]
	mov	qword ptr [rsi + 8*rax], rbx
	mov	rbx, qword ptr [r11 + 8*rax - 8]
	xor	rbx, qword ptr [r15 + 8*rax]
	mov	qword ptr [rdi + 8*rax - 8], rbx
	mov	rbx, qword ptr [rbp + 8*rax]
	xor	rbx, qword ptr [r12 + 8*rax + 8]
	mov	qword ptr [rsi + 8*rax + 8], rbx
	mov	rbx, qword ptr [r11 + 8*rax]
	xor	rbx, qword ptr [r15 + 8*rax + 8]
	mov	qword ptr [rdi + 8*rax], rbx
	add	rax, 2
	cmp	r9, rax
	jne	.LBB1_8
.LBB1_9:
	test	r10b, 2
	mov	rbx, r8
	je	.LBB1_11
# %bb.10:
	lea	rdi, [rax + rcx]
	mov	rbp, qword ptr [r12 + 8*rdi]
	xor	rbp, qword ptr [r12 + 8*rax]
	mov	qword ptr [rsi + 8*rax], rbp
	mov	rdi, qword ptr [r15 + 8*rdi]
	xor	rdi, qword ptr [r15 + 8*rax]
	mov	qword ptr [rdx + 8*rax], rdi
.LBB1_11:
	lea	r13, [rdx + 8*rcx]
	cmp	r14, rcx
	jae	.LBB1_13
# %bb.12:
	mov	rax, qword ptr [r12 + 8*r14]
	mov	qword ptr [rsi + 8*r14], rax
	mov	rax, qword ptr [r15 + 8*r14]
	mov	qword ptr [rdx + 8*r14], rax
.LBB1_13:
	mov	rdi, r13
	mov	r14, rcx
	mov	r15, qword ptr [rsp + 8]        # 8-byte Reload
	mov	r8, r15
	call	karatsuba
	mov	r8, qword ptr [rsp + 24]        # 8-byte Reload
	mov	rbp, qword ptr [rsp + 64]       # 8-byte Reload
	test	rbp, rbp
	mov	r10, qword ptr [rsp + 16]       # 8-byte Reload
	mov	r11, qword ptr [rsp + 40]       # 8-byte Reload
	je	.LBB1_28
# %bb.14:
	cmp	rbp, 4
	jb	.LBB1_15
# %bb.16:
	cmp	r13, r10
	jae	.LBB1_19
# %bb.17:
	cmp	r15, rbx
	jbe	.LBB1_19
.LBB1_15:
	xor	eax, eax
.LBB1_22:
	mov	edx, ebp
	sub	edx, eax
	mov	rcx, rax
	not	rcx
	add	rcx, rbp
	and	rdx, 3
	je	.LBB1_25
# %bb.23:
	shl	rdx, 3
	.p2align	4, 0x90
.LBB1_24:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbx + 8*rax]
	xor	qword ptr [r13 + 8*rax], rsi
	add	rax, 1
	add	rdx, -8
	jne	.LBB1_24
.LBB1_25:
	cmp	rcx, 3
	jb	.LBB1_28
# %bb.26:
	lea	rcx, [r8 + 8*rbp]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_27:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rbx + 8*rax]
	xor	qword ptr [rcx + 8*rax - 24], rdx
	mov	rdx, qword ptr [rbx + 8*rax + 8]
	xor	qword ptr [rcx + 8*rax - 16], rdx
	mov	rdx, qword ptr [rbx + 8*rax + 16]
	xor	qword ptr [rcx + 8*rax - 8], rdx
	mov	rdx, qword ptr [rbx + 8*rax + 24]
	xor	qword ptr [rcx + 8*rax], rdx
	add	rax, 4
	cmp	rbp, rax
	jne	.LBB1_27
	jmp	.LBB1_28
.LBB1_19:
	mov	rcx, qword ptr [rsp + 32]       # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 2
	mov	rax, rbp
	sub	rax, rcx
	lea	rdx, [r8 + 8*rbp]
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_20:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_20
# %bb.21:
	test	rcx, rcx
	jne	.LBB1_22
.LBB1_28:
	mov	rax, r11
	and	rax, -2
	mov	r9, r14
	je	.LBB1_42
# %bb.29:
	cmp	rax, 4
	jb	.LBB1_30
# %bb.31:
	lea	rcx, [rax + rbp]
	lea	rdx, [rbx + 8*rcx]
	cmp	r13, rdx
	jae	.LBB1_34
# %bb.32:
	lea	rcx, [r8 + 8*rcx]
	cmp	r10, rcx
	jae	.LBB1_34
.LBB1_30:
	xor	ecx, ecx
.LBB1_37:
	mov	esi, eax
	sub	esi, ecx
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	and	rsi, 3
	je	.LBB1_39
	.p2align	4, 0x90
.LBB1_38:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r10 + 8*rcx]
	xor	qword ptr [r13 + 8*rcx], rdi
	add	rcx, 1
	add	rsi, -1
	jne	.LBB1_38
.LBB1_39:
	cmp	rdx, 3
	jb	.LBB1_42
# %bb.40:
	lea	rdx, [rbx + 8*rbp]
	add	rdx, 24
	lea	rsi, [r8 + 8*rbp]
	add	rsi, 24
	.p2align	4, 0x90
.LBB1_41:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_41
	jmp	.LBB1_42
.LBB1_34:
	and	r11d, 2
	mov	rcx, rax
	sub	rcx, r11
	lea	rdx, [r8 + 8*rbp]
	add	rdx, 16
	lea	rsi, [rbx + 8*rbp]
	add	rsi, 16
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_35:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_35
# %bb.36:
	test	r11, r11
	jne	.LBB1_37
.LBB1_42:
	test	rbp, rbp
	je	.LBB1_56
# %bb.43:
	cmp	rbp, 4
	jb	.LBB1_44
# %bb.45:
	lea	rax, [rbx + 8*r9]
	cmp	rax, r15
	jae	.LBB1_48
# %bb.46:
	lea	rax, [r9 + 2*r9]
	lea	rax, [rbx + 8*rax]
	cmp	r13, rax
	jae	.LBB1_48
.LBB1_44:
	xor	eax, eax
.LBB1_51:
	lea	rcx, [rax + 1]
	test	al, 1
	je	.LBB1_53
# %bb.52:
	mov	rdx, qword ptr [r13 + 8*rax]
	add	rax, r9
	xor	qword ptr [rbx + 8*rax], rdx
	mov	rax, rcx
.LBB1_53:
	cmp	rbp, rcx
	je	.LBB1_56
# %bb.54:
	lea	rcx, [r8 + 8*rbp]
	add	rcx, 8
	lea	rdx, [rbx + 8*r9]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_55:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rcx + 8*rax - 8]
	xor	qword ptr [rdx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rcx + 8*rax]
	xor	qword ptr [rdx + 8*rax], rsi
	add	rax, 2
	cmp	rbp, rax
	jne	.LBB1_55
	jmp	.LBB1_56
.LBB1_48:
	mov	rcx, qword ptr [rsp + 32]       # 8-byte Reload
	and	ecx, 2
	mov	rax, rbp
	mov	rdi, rcx
	sub	rax, rcx
	lea	rcx, [rbx + 8*r9]
	add	rcx, 16
	lea	rdx, [r8 + 8*rbp]
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_49:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_49
# %bb.50:
	test	rdi, rdi
	jne	.LBB1_51
.LBB1_56:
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
	.ident	"Debian clang version 14.0.6"
	.section	".note.GNU-stack","",@progbits
	.addrsig
