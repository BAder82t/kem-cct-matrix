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
	mov	qword ptr [rsp + 72], rdi       # 8-byte Spill
	je	.LBB1_10
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	mov	r15, r8
	mov	r13, rbx
	mov	rbp, rbx
	shr	rbp
	lea	r12, [rbx + 1]
	mov	rbx, r12
	shr	rbx
	lea	rcx, [r8 + 8*rbx]
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
	lea	rcx, [rcx + 8*rbx]
	mov	qword ptr [rsp], rcx            # 8-byte Spill
	mov	qword ptr [rsp + 16], r12       # 8-byte Spill
	and	r12, -2
	lea	rcx, [rdi + 8*r12]
	mov	qword ptr [rsp + 40], rcx       # 8-byte Spill
	mov	r14, rbx
	shl	r14, 5
	add	r14, r8
	lea	rcx, [rsi + 8*rbx]
	mov	qword ptr [rsp + 64], rcx       # 8-byte Spill
	lea	rcx, [rdx + 8*rbx]
	mov	qword ptr [rsp + 56], rcx       # 8-byte Spill
	mov	rcx, rbx
	mov	qword ptr [rsp + 8], rdx        # 8-byte Spill
	mov	r8, r14
	mov	qword ptr [rsp + 48], rsi       # 8-byte Spill
	call	karatsuba
	mov	rdi, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 64]       # 8-byte Reload
	mov	rdx, qword ptr [rsp + 56]       # 8-byte Reload
	mov	rcx, rbp
	mov	r8, r14
	call	karatsuba
	mov	r8, r14
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	rsi, r15
	test	r13, r13
	je	.LBB1_1
# %bb.3:
	mov	r10, qword ptr [rsp + 64]       # 8-byte Reload
	mov	r9, qword ptr [rsp + 56]        # 8-byte Reload
	mov	r14, qword ptr [rsp + 48]       # 8-byte Reload
	mov	rdx, rbx
	mov	rsi, r12
	cmp	r13, 52
	mov	qword ptr [rsp + 32], r8        # 8-byte Spill
	jae	.LBB1_43
# %bb.4:
	xor	eax, eax
	mov	rbx, rsi
	mov	r12, r15
	mov	r15, rdx
.LBB1_5:
	mov	rcx, rax
	or	rcx, 1
	test	r13b, 2
	je	.LBB1_7
# %bb.6:
	lea	rdx, [rax + r15]
	mov	rdi, r14
	mov	rsi, qword ptr [r14 + 8*rdx]
	xor	rsi, qword ptr [r14 + 8*rax]
	mov	qword ptr [r12 + 8*rax], rsi
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdx]
	xor	rdx, qword ptr [rsi + 8*rax]
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	qword ptr [rsi + 8*rax], rdx
	mov	rax, rcx
.LBB1_7:
	mov	rdx, rbp
	cmp	rbp, rcx
	je	.LBB1_54
# %bb.8:
	mov	rcx, rbp
	sub	rcx, rax
	lea	rdx, [r12 + 8*rax]
	add	rdx, 8
	mov	r9, qword ptr [rsp + 16]        # 8-byte Reload
	shr	r9
	lea	rsi, [rdx + 8*r9]
	mov	r8, qword ptr [rsp + 8]         # 8-byte Reload
	lea	rdi, [r8 + 8*rax]
	add	rdi, 8
	add	r9, rax
	lea	r8, [r8 + 8*r9]
	add	r8, 8
	mov	r10, r14
	lea	r9, [r14 + 8*r9]
	add	r9, 8
	lea	rax, [r14 + 8*rax]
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
	jmp	.LBB1_54
.LBB1_10:
	mov	rax, qword ptr [rsi]
	mov	rcx, qword ptr [rdx]
	movabs	rsi, 1152921504606846975
	mov	qword ptr [rsp + 80], rcx       # 8-byte Spill
	and	rsi, rcx
	lea	rdi, [rsi + rsi]
	mov	r8, rdi
	xor	r8, rsi
	lea	r9, [4*rsi]
	mov	r11, r9
	xor	r11, rsi
	lea	rbx, [r8 + r8]
	mov	r14, rbx
	xor	r14, rsi
	lea	r15, [8*rsi]
	mov	r12, r15
	xor	r12, rsi
	lea	rbp, [r11 + r11]
	mov	qword ptr [rsp + 16], rbp       # 8-byte Spill
	xor	rbp, rsi
	lea	r10, [4*r8]
	mov	qword ptr [rsp + 48], r10       # 8-byte Spill
	xor	r10, rsi
	lea	r13, [r14 + r14]
	mov	qword ptr [rsp + 32], r13       # 8-byte Spill
	xor	r13, rsi
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
                                        # kill: def $eax killed $eax killed $rax def $rax
	and	eax, 15
	cmp	rax, 1
	mov	edx, 0
	mov	qword ptr [rsp + 176], rsi      # 8-byte Spill
	cmove	rdx, rsi
	cmp	rax, 2
	mov	ecx, 0
	mov	qword ptr [rsp + 168], rdi      # 8-byte Spill
	cmove	rcx, rdi
	xor	rcx, rdx
	cmp	rax, 3
	mov	edx, 0
	mov	qword ptr [rsp + 160], r8       # 8-byte Spill
	cmove	rdx, r8
	mov	qword ptr [rsp], rdx            # 8-byte Spill
	cmp	rax, 4
	mov	edx, 0
	mov	qword ptr [rsp + 152], r9       # 8-byte Spill
	cmove	rdx, r9
	cmp	rax, 5
	mov	esi, 0
	mov	qword ptr [rsp + 144], r11      # 8-byte Spill
	cmove	rsi, r11
	cmp	rax, 6
	mov	r8d, 0
	mov	qword ptr [rsp + 136], rbx      # 8-byte Spill
	cmove	r8, rbx
	cmp	rax, 7
	mov	edi, 0
	mov	qword ptr [rsp + 128], r14      # 8-byte Spill
	cmove	rdi, r14
	cmp	rax, 8
	mov	r14d, 0
	mov	qword ptr [rsp + 120], r15      # 8-byte Spill
	cmove	r14, r15
	cmp	rax, 9
	mov	r9d, 0
	mov	qword ptr [rsp + 112], r12      # 8-byte Spill
	cmove	r9, r12
	cmp	rax, 10
	mov	r15d, 0
	cmove	r15, qword ptr [rsp + 16]       # 8-byte Folded Reload
	cmp	rax, 11
	mov	ebx, 0
	mov	qword ptr [rsp + 104], rbp      # 8-byte Spill
	cmove	rbx, rbp
	cmp	rax, 12
	mov	r11d, 0
	cmove	r11, qword ptr [rsp + 48]       # 8-byte Folded Reload
	cmp	rax, 13
	mov	ebp, 0
	mov	qword ptr [rsp + 96], r10       # 8-byte Spill
	cmove	rbp, r10
	cmp	rax, 14
	mov	r12d, 0
	cmove	r12, qword ptr [rsp + 32]       # 8-byte Folded Reload
	cmp	rax, 15
	mov	eax, 0
	mov	qword ptr [rsp + 88], r13       # 8-byte Spill
	cmove	rax, r13
	xor	r14, rdx
	xor	r14, rcx
	xor	rsi, qword ptr [rsp]            # 8-byte Folded Reload
	xor	rsi, r14
	xor	r9, r8
	xor	r8d, r8d
	xor	r9, rsi
	xor	r11, r15
	xor	r11, rdi
	xor	r11, r9
	xor	rbp, rbx
	xor	rbp, r12
	xor	rbp, r11
	xor	rbp, rax
	mov	edx, 60
	xor	r11d, r11d
	jmp	.LBB1_12
	.p2align	4, 0x90
.LBB1_11:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r13, qword ptr [rsp + 64]       # 8-byte Folded Reload
	xor	r10, r12
	xor	r10, r13
	xor	rbp, rbx
	xor	rbp, qword ptr [rsp + 40]       # 8-byte Folded Reload
	xor	rbp, r10
	xor	r9, r8
	xor	r9, rax
	xor	r9, rcx
	xor	r9, rbp
	xor	rdi, r15
	xor	rdi, r14
	xor	rdi, r11
	xor	rdi, r9
	mov	rax, rdi
	mov	r8, qword ptr [rsp + 24]        # 8-byte Reload
	mov	ecx, r8d
	shl	rax, cl
	mov	ecx, edx
	shr	rdi, cl
	mov	rbp, qword ptr [rsp]            # 8-byte Reload
	xor	rbp, rax
	mov	r11, qword ptr [rsp + 56]       # 8-byte Reload
	xor	r11, rdi
	add	rdx, -4
	cmp	r8, 60
	jae	.LBB1_42
.LBB1_12:                               # =>This Inner Loop Header: Depth=1
	add	r8, 4
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	ecx, r8d
	shr	rsi, cl
	and	esi, 15
	mov	rax, qword ptr [rsp + 176]      # 8-byte Reload
	cmp	rsi, 1
	je	.LBB1_13
# %bb.27:                               #   in Loop: Header=BB1_12 Depth=1
	xor	eax, eax
	mov	r13, qword ptr [rsp + 168]      # 8-byte Reload
	cmp	rsi, 2
	jne	.LBB1_28
.LBB1_14:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r10, qword ptr [rsp + 160]      # 8-byte Reload
	cmp	rsi, 3
	je	.LBB1_15
.LBB1_29:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r10d, r10d
	mov	qword ptr [rsp], rbp            # 8-byte Spill
	mov	r12, qword ptr [rsp + 152]      # 8-byte Reload
	cmp	rsi, 4
	jne	.LBB1_30
.LBB1_16:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rbp, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 5
	je	.LBB1_17
.LBB1_31:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ebp, ebp
	mov	rbx, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 6
	jne	.LBB1_32
.LBB1_18:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rcx, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 7
	je	.LBB1_19
.LBB1_33:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ecx, ecx
	mov	qword ptr [rsp + 24], r8        # 8-byte Spill
	mov	r9, qword ptr [rsp + 120]       # 8-byte Reload
	cmp	rsi, 8
	jne	.LBB1_34
.LBB1_20:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 64], rax       # 8-byte Spill
	mov	r8, qword ptr [rsp + 112]       # 8-byte Reload
	cmp	rsi, 9
	je	.LBB1_21
.LBB1_35:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r8d, r8d
	mov	qword ptr [rsp + 40], rcx       # 8-byte Spill
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	cmp	rsi, 10
	jne	.LBB1_36
.LBB1_22:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rcx, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 11
	je	.LBB1_23
.LBB1_37:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ecx, ecx
	mov	rdi, qword ptr [rsp + 48]       # 8-byte Reload
	cmp	rsi, 12
	jne	.LBB1_38
.LBB1_24:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r15, qword ptr [rsp + 96]       # 8-byte Reload
	cmp	rsi, 13
	je	.LBB1_25
.LBB1_39:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r15d, r15d
	mov	qword ptr [rsp + 56], r11       # 8-byte Spill
	mov	r14, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rsi, 14
	jne	.LBB1_40
.LBB1_26:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r11, qword ptr [rsp + 88]       # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_11
	jmp	.LBB1_41
	.p2align	4, 0x90
.LBB1_13:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r13, qword ptr [rsp + 168]      # 8-byte Reload
	cmp	rsi, 2
	je	.LBB1_14
.LBB1_28:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r13d, r13d
	mov	r10, qword ptr [rsp + 160]      # 8-byte Reload
	cmp	rsi, 3
	jne	.LBB1_29
.LBB1_15:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp], rbp            # 8-byte Spill
	mov	r12, qword ptr [rsp + 152]      # 8-byte Reload
	cmp	rsi, 4
	je	.LBB1_16
.LBB1_30:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r12d, r12d
	mov	rbp, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 5
	jne	.LBB1_31
.LBB1_17:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rbx, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 6
	je	.LBB1_18
.LBB1_32:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ebx, ebx
	mov	rcx, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 7
	jne	.LBB1_33
.LBB1_19:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 24], r8        # 8-byte Spill
	mov	r9, qword ptr [rsp + 120]       # 8-byte Reload
	cmp	rsi, 8
	je	.LBB1_20
.LBB1_34:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r9d, r9d
	mov	qword ptr [rsp + 64], rax       # 8-byte Spill
	mov	r8, qword ptr [rsp + 112]       # 8-byte Reload
	cmp	rsi, 9
	jne	.LBB1_35
.LBB1_21:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 40], rcx       # 8-byte Spill
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	cmp	rsi, 10
	je	.LBB1_22
.LBB1_36:                               #   in Loop: Header=BB1_12 Depth=1
	xor	eax, eax
	mov	rcx, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 11
	jne	.LBB1_37
.LBB1_23:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rdi, qword ptr [rsp + 48]       # 8-byte Reload
	cmp	rsi, 12
	je	.LBB1_24
.LBB1_38:                               #   in Loop: Header=BB1_12 Depth=1
	xor	edi, edi
	mov	r15, qword ptr [rsp + 96]       # 8-byte Reload
	cmp	rsi, 13
	jne	.LBB1_39
.LBB1_25:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 56], r11       # 8-byte Spill
	mov	r14, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rsi, 14
	je	.LBB1_26
.LBB1_40:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r14d, r14d
	mov	r11, qword ptr [rsp + 88]       # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_11
.LBB1_41:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r11d, r11d
	jmp	.LBB1_11
.LBB1_42:
	mov	r10, qword ptr [rsp + 80]       # 8-byte Reload
	lea	rax, [8*r10]
	sar	rax, 63
	lea	rcx, [4*r10]
	sar	rcx, 63
	lea	rdx, [r10 + r10]
	sar	rdx, 63
	sar	r10, 63
	mov	r9, qword ptr [rsp + 8]         # 8-byte Reload
	mov	rsi, r9
	shl	rsi, 60
	and	rsi, rax
	mov	rdi, r9
	shr	rdi, 4
	and	rdi, rax
	mov	r8, r9
	shl	r8, 61
	and	r8, rcx
	mov	rax, r9
	shr	rax, 3
	and	rax, rcx
	mov	rcx, r9
	shl	rcx, 62
	and	rcx, rdx
	xor	rcx, rsi
	mov	rsi, r9
	shr	rsi, 2
	and	rsi, rdx
	xor	rsi, rdi
	mov	rdx, r9
	shl	rdx, 63
	and	rdx, r10
	xor	rdx, r8
	xor	rdx, rcx
	xor	rdx, rbp
	shr	r9
	and	r9, r10
	xor	r9, rax
	xor	r9, rsi
	xor	r9, r11
	mov	rax, qword ptr [rsp + 72]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r9
	jmp	.LBB1_101
.LBB1_43:
	mov	r12, r15
	mov	rcx, r15
	sub	rcx, r14
	xor	eax, eax
	cmp	rcx, 16
	mov	r15, rdx
	jb	.LBB1_107
# %bb.44:
	mov	r8, r14
	lea	rcx, [r12 + 8*r15]
	mov	rdx, rcx
	sub	rdx, r14
	cmp	rdx, 16
	jb	.LBB1_107
# %bb.45:
	mov	rdx, r12
	mov	r8, qword ptr [rsp + 8]         # 8-byte Reload
	sub	rdx, r8
	cmp	rdx, 16
	jb	.LBB1_107
# %bb.46:
	sub	rcx, r8
	cmp	rcx, 16
	jb	.LBB1_107
# %bb.47:
	mov	rcx, r12
	sub	rcx, r10
	cmp	rcx, 16
	jb	.LBB1_107
# %bb.48:
	sub	r9, r12
	cmp	r9, 16
	jb	.LBB1_107
# %bb.49:
	mov	rcx, r8
	sub	rcx, r12
	cmp	rcx, 16
	mov	rbx, rsi
	jb	.LBB1_5
# %bb.50:
	lea	rcx, [8*r15]
	cmp	rcx, 16
	jb	.LBB1_5
# %bb.51:
	mov	r10, rbp
	mov	rax, rbp
	and	rax, -2
	mov	r8, qword ptr [rsp + 8]         # 8-byte Reload
	lea	rdx, [r8 + rcx]
	mov	r9, r14
	lea	rsi, [r14 + rcx]
	add	rcx, r12
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_52:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r9 + 8*rdi]
	movups	xmm1, xmmword ptr [rsi + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r12 + 8*rdi], xmm1
	movups	xmm0, xmmword ptr [r8 + 8*rdi]
	movups	xmm1, xmmword ptr [rdx + 8*rdi]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rcx + 8*rdi], xmm1
	add	rdi, 2
	cmp	rax, rdi
	jne	.LBB1_52
# %bb.53:
	cmp	r10, rax
	jne	.LBB1_5
.LBB1_54:
	cmp	rbp, r15
	jae	.LBB1_56
# %bb.55:
	mov	rax, qword ptr [r14 + 8*rbp]
	mov	qword ptr [r12 + 8*rbp], rax
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rbp]
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	qword ptr [rdx + 8*rbp], rax
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	rsi, r12
	mov	rcx, r15
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	call	karatsuba
	mov	r11, qword ptr [rsp + 72]       # 8-byte Reload
	jmp	.LBB1_57
.LBB1_56:
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	rsi, r12
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rcx, r15
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	call	karatsuba
	test	r13, r13
	mov	r11, qword ptr [rsp + 72]       # 8-byte Reload
	je	.LBB1_101
.LBB1_57:
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	rbx, 10
	jae	.LBB1_59
# %bb.58:
	xor	ecx, ecx
	mov	r14, qword ptr [rsp + 40]       # 8-byte Reload
	jmp	.LBB1_65
.LBB1_59:
	lea	rcx, [r11 + 8*rax]
	cmp	qword ptr [rsp], rcx            # 8-byte Folded Reload
	mov	r14, qword ptr [rsp + 40]       # 8-byte Reload
	jae	.LBB1_62
# %bb.60:
	mov	rcx, r15
	shl	rcx, 4
	add	rcx, r12
	lea	rcx, [rcx + 8*rax]
	cmp	rcx, r11
	jbe	.LBB1_62
# %bb.61:
	xor	ecx, ecx
	jmp	.LBB1_65
.LBB1_62:
	mov	rcx, rax
	and	rcx, -4
	lea	rdx, [8*r13 + 8]
	and	rdx, -16
	add	rdx, r12
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_63:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_63
# %bb.64:
	cmp	rax, rcx
	je	.LBB1_71
.LBB1_65:
	mov	rsi, rax
	mov	rdx, rcx
	and	rsi, 3
	je	.LBB1_68
# %bb.66:
	lea	rdi, [8*r13 + 8]
	and	rdi, -16
	add	rdi, r12
	shl	esi, 3
	mov	rdx, rcx
	.p2align	4, 0x90
.LBB1_67:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r11 + 8*rdx]
	xor	qword ptr [rdi + 8*rdx], r8
	inc	rdx
	add	rsi, -8
	jne	.LBB1_67
.LBB1_68:
	sub	rcx, rax
	cmp	rcx, -4
	ja	.LBB1_71
# %bb.69:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	and	rax, -2
	lea	rcx, [r12 + 8*rax]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_70:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_70
.LBB1_71:
	test	r13, r13
	je	.LBB1_74
# %bb.72:
	mov	rax, r13
	and	rax, -2
	cmp	rax, 1
	mov	rcx, rax
	adc	rcx, 0
	cmp	rax, 10
	jb	.LBB1_73
# %bb.75:
	mov	rdx, r15
	shl	rdx, 4
	lea	rdx, [rdx + 8*rcx]
	lea	rsi, [r11 + rdx]
	cmp	qword ptr [rsp], rsi            # 8-byte Folded Reload
	jae	.LBB1_78
# %bb.76:
	add	rdx, r12
	cmp	r14, rdx
	jae	.LBB1_78
.LBB1_73:
	xor	edx, edx
.LBB1_81:
	mov	rdi, rcx
	mov	rsi, rdx
	and	rdi, 3
	je	.LBB1_84
# %bb.82:
	lea	r8, [8*r13 + 8]
	and	r8, -16
	lea	r9, [r11 + r8]
	add	r8, r12
	mov	rsi, rdx
	.p2align	4, 0x90
.LBB1_83:                               # =>This Inner Loop Header: Depth=1
	mov	r10, qword ptr [r9 + 8*rsi]
	xor	qword ptr [r8 + 8*rsi], r10
	inc	rsi
	dec	rdi
	jne	.LBB1_83
.LBB1_84:
	sub	rdx, rcx
	cmp	rdx, -4
	ja	.LBB1_87
# %bb.85:
	lea	rdx, [8*r13 + 8]
	and	rdx, -16
	lea	rcx, [r11 + rdx]
	add	rcx, 24
	add	rdx, r12
	add	rdx, 24
	.p2align	4, 0x90
.LBB1_86:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_86
	jmp	.LBB1_87
.LBB1_74:
	xor	ebx, ebx
.LBB1_87:
	lea	rcx, [r11 + 8*r15]
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	rbx, 14
	jb	.LBB1_88
# %bb.89:
	mov	rdx, r15
	shl	rdx, 4
	add	rdx, r12
	lea	rdx, [rdx + 8*rax]
	cmp	rcx, rdx
	jae	.LBB1_92
# %bb.90:
	add	r15, rax
	lea	rdx, [r11 + 8*r15]
	cmp	qword ptr [rsp], rdx            # 8-byte Folded Reload
	jae	.LBB1_92
.LBB1_88:
	xor	edx, edx
.LBB1_95:
	mov	rdi, rax
	mov	rsi, rdx
	and	rdi, 3
	je	.LBB1_98
# %bb.96:
	lea	r8, [8*r13 + 8]
	and	r8, -16
	add	r8, r12
	mov	rsi, rdx
	.p2align	4, 0x90
.LBB1_97:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [r8 + 8*rsi]
	xor	qword ptr [rcx + 8*rsi], r9
	inc	rsi
	dec	rdi
	jne	.LBB1_97
.LBB1_98:
	sub	rdx, rax
	cmp	rdx, -4
	ja	.LBB1_101
# %bb.99:
	mov	rcx, qword ptr [rsp + 16]       # 8-byte Reload
	shr	rcx
	lea	rax, [r11 + 8*rcx]
	add	rax, 24
	shl	rcx, 4
	add	rcx, r12
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_100:                              # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_100
	jmp	.LBB1_101
.LBB1_92:
	mov	rdx, rax
	and	rdx, -4
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	shr	rdi
	lea	rsi, [r11 + 8*rdi]
	add	rsi, 16
	shl	rdi, 4
	add	rdi, r12
	add	rdi, 16
	xor	r8d, r8d
	.p2align	4, 0x90
.LBB1_93:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_93
# %bb.94:
	cmp	rax, rdx
	jne	.LBB1_95
.LBB1_101:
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
.LBB1_78:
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
.LBB1_79:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_79
# %bb.80:
	cmp	rcx, rdx
	je	.LBB1_87
	jmp	.LBB1_81
.LBB1_107:
	mov	rbx, rsi
	jmp	.LBB1_5
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 18.1.8 (++20240731024826+3b5b5c1ec4a3-1~exp1~20240731144843.145)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
