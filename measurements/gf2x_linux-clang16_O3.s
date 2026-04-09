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
	sub	rsp, 152
	.cfi_def_cfa_offset 208
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	rbx, rdi
	cmp	rcx, 1
	jne	.LBB1_33
# %bb.1:
	mov	qword ptr [rsp + 96], rbx       # 8-byte Spill
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	rdx, 1152921504606846975
	mov	qword ptr [rsp + 88], rax       # 8-byte Spill
	and	rdx, rax
	lea	rsi, [rdx + rdx]
	mov	rdi, rsi
	xor	rdi, rdx
	lea	r8, [4*rdx]
	mov	r9, r8
	xor	r9, rdx
	lea	r11, [rdi + rdi]
	mov	r14, r11
	xor	r14, rdx
	lea	r15, [8*rdx]
	mov	r12, r15
	xor	r12, rdx
	lea	r13, [r9 + r9]
	mov	rbp, r13
	xor	rbp, rdx
	lea	r10, [4*rdi]
	mov	qword ptr [rsp + 40], r10       # 8-byte Spill
	xor	r10, rdx
	lea	rax, [r14 + r14]
	mov	qword ptr [rsp + 24], rax       # 8-byte Spill
	xor	rax, rdx
	mov	qword ptr [rsp], rax            # 8-byte Spill
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	cmp	rcx, 1
	mov	eax, 0
	mov	qword ptr [rsp + 32], rdx       # 8-byte Spill
	cmove	rax, rdx
	cmp	rcx, 2
	mov	edx, 0
	mov	qword ptr [rsp + 80], rsi       # 8-byte Spill
	cmove	rdx, rsi
	xor	rdx, rax
	cmp	rcx, 3
	mov	eax, 0
	mov	qword ptr [rsp + 72], rdi       # 8-byte Spill
	cmove	rax, rdi
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	cmp	rcx, 4
	mov	ebx, 0
	mov	qword ptr [rsp + 64], r8        # 8-byte Spill
	cmove	rbx, r8
	cmp	rcx, 5
	mov	r8d, 0
	mov	qword ptr [rsp + 56], r9        # 8-byte Spill
	cmove	r8, r9
	cmp	rcx, 6
	mov	esi, 0
	mov	qword ptr [rsp + 48], r11       # 8-byte Spill
	cmove	rsi, r11
	cmp	rcx, 7
	mov	r9d, 0
	mov	qword ptr [rsp + 144], r14      # 8-byte Spill
	cmove	r9, r14
	cmp	rcx, 8
	mov	eax, 0
	mov	qword ptr [rsp + 136], r15      # 8-byte Spill
	cmove	rax, r15
	cmp	rcx, 9
	mov	r11d, 0
	mov	qword ptr [rsp + 128], r12      # 8-byte Spill
	cmove	r11, r12
	cmp	rcx, 10
	mov	edi, 0
	mov	qword ptr [rsp + 120], r13      # 8-byte Spill
	cmove	rdi, r13
	cmp	rcx, 11
	mov	r12d, 0
	mov	qword ptr [rsp + 112], rbp      # 8-byte Spill
	cmove	r12, rbp
	cmp	rcx, 12
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 40]       # 8-byte Folded Reload
	cmp	rcx, 13
	mov	r15d, 0
	mov	qword ptr [rsp + 104], r10      # 8-byte Spill
	cmove	r15, r10
	cmp	rcx, 14
	mov	r13d, 0
	cmove	r13, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	rcx, 15
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp]            # 8-byte Folded Reload
	xor	rax, rbx
	xor	rax, rdx
	xor	r8, qword ptr [rsp + 16]        # 8-byte Folded Reload
	xor	r8, rax
	xor	r11, rsi
	xor	r11, r8
	xor	r14, rdi
	xor	edi, edi
	xor	r14, r9
	xor	r14, r11
	xor	r15, r12
	xor	r15, r13
	xor	r15, r14
	xor	r15, rcx
	mov	edx, 60
	xor	r11d, r11d
	jmp	.LBB1_3
	.p2align	4, 0x90
.LBB1_2:                                #   in Loop: Header=BB1_3 Depth=1
	xor	r8, rax
	xor	rbx, r8
	mov	rax, rbx
	mov	ecx, edi
	shl	rax, cl
	mov	ecx, edx
	shr	rbx, cl
	xor	r15, rax
	xor	r11, rbx
	add	rdx, -4
	cmp	rdi, 60
	jae	.LBB1_36
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	add	rdi, 4
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	ecx, edi
	shr	rsi, cl
	and	esi, 15
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	cmp	rsi, 1
	je	.LBB1_4
# %bb.23:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8d, r8d
	mov	rbx, qword ptr [rsp + 80]       # 8-byte Reload
	cmp	rsi, 2
	jne	.LBB1_24
.LBB1_5:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r10, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 3
	je	.LBB1_6
.LBB1_25:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r10d, r10d
	mov	r9, qword ptr [rsp + 64]        # 8-byte Reload
	cmp	rsi, 4
	jne	.LBB1_26
.LBB1_7:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rcx, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 5
	je	.LBB1_8
.LBB1_27:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ecx, ecx
	mov	r13, qword ptr [rsp + 48]       # 8-byte Reload
	cmp	rsi, 6
	jne	.LBB1_28
.LBB1_9:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r14, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 7
	je	.LBB1_10
.LBB1_29:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r14d, r14d
	mov	qword ptr [rsp + 16], r15       # 8-byte Spill
	mov	r12, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 8
	jne	.LBB1_30
.LBB1_11:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r15, rdi
	mov	rax, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 9
	je	.LBB1_12
.LBB1_31:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	mov	rdi, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 10
	jne	.LBB1_32
.LBB1_13:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rbp, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 11
	je	.LBB1_15
.LBB1_14:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebp, ebp
.LBB1_15:                               #   in Loop: Header=BB1_3 Depth=1
	xor	rbx, r8
	xor	r10, r9
	xor	rcx, r13
	xor	r12, rax
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	cmp	rsi, 12
	je	.LBB1_17
# %bb.16:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8d, r8d
.LBB1_17:                               #   in Loop: Header=BB1_3 Depth=1
	xor	rbx, r10
	xor	rcx, r14
	xor	r12, rdi
	mov	rax, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 13
	je	.LBB1_19
# %bb.18:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
.LBB1_19:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8, rax
	xor	rbx, rcx
	xor	r12, rbp
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	cmp	rsi, 14
	mov	rdi, r15
	je	.LBB1_21
# %bb.20:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
.LBB1_21:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8, rax
	xor	rbx, r12
	mov	rax, qword ptr [rsp]            # 8-byte Reload
	cmp	rsi, 15
	mov	r15, qword ptr [rsp + 16]       # 8-byte Reload
	je	.LBB1_2
# %bb.22:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	jmp	.LBB1_2
	.p2align	4, 0x90
.LBB1_4:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rbx, qword ptr [rsp + 80]       # 8-byte Reload
	cmp	rsi, 2
	je	.LBB1_5
.LBB1_24:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebx, ebx
	mov	r10, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 3
	jne	.LBB1_25
.LBB1_6:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r9, qword ptr [rsp + 64]        # 8-byte Reload
	cmp	rsi, 4
	je	.LBB1_7
.LBB1_26:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r9d, r9d
	mov	rcx, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 5
	jne	.LBB1_27
.LBB1_8:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r13, qword ptr [rsp + 48]       # 8-byte Reload
	cmp	rsi, 6
	je	.LBB1_9
.LBB1_28:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r13d, r13d
	mov	r14, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 7
	jne	.LBB1_29
.LBB1_10:                               #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 16], r15       # 8-byte Spill
	mov	r12, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 8
	je	.LBB1_11
.LBB1_30:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r12d, r12d
	mov	r15, rdi
	mov	rax, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 9
	jne	.LBB1_31
.LBB1_12:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rdi, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 10
	je	.LBB1_13
.LBB1_32:                               #   in Loop: Header=BB1_3 Depth=1
	xor	edi, edi
	mov	rbp, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 11
	jne	.LBB1_14
	jmp	.LBB1_15
.LBB1_33:
	mov	rax, rcx
	mov	r14, rcx
	shr	r14
	lea	r13, [rcx + 1]
	mov	rcx, r13
	shr	rcx
	lea	rdi, [r8 + 8*rcx]
	mov	qword ptr [rsp + 56], rdi       # 8-byte Spill
	mov	qword ptr [rsp + 48], r13       # 8-byte Spill
	and	r13, -2
	mov	qword ptr [rsp + 40], rax       # 8-byte Spill
	mov	qword ptr [rsp + 64], r13       # 8-byte Spill
	lea	r15, [rbx + 8*r13]
	mov	r12, rcx
	shl	r12, 5
	mov	qword ptr [rsp + 24], r8        # 8-byte Spill
	add	r12, r8
	lea	rbp, [rsi + 8*rcx]
	lea	r13, [rdx + 8*rcx]
	mov	rdi, rbx
	mov	qword ptr [rsp], rsi            # 8-byte Spill
	mov	qword ptr [rsp + 32], rdx       # 8-byte Spill
	mov	qword ptr [rsp + 16], rcx       # 8-byte Spill
	mov	r8, r12
	call	karatsuba
	mov	qword ptr [rsp + 72], r15       # 8-byte Spill
	mov	rdi, r15
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	mov	r15, rbp
	mov	rsi, rbp
	mov	rbp, r13
	mov	rdx, r13
	mov	r13, rax
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	mov	rcx, r14
	mov	r14, qword ptr [rsp + 56]       # 8-byte Reload
	mov	qword ptr [rsp + 80], r12       # 8-byte Spill
	mov	r8, r12
	call	karatsuba
	test	r13, r13
	je	.LBB1_62
# %bb.34:
	cmp	r13, 100
	jae	.LBB1_37
# %bb.35:
	xor	eax, eax
	jmp	.LBB1_57
.LBB1_36:
	mov	r10, qword ptr [rsp + 88]       # 8-byte Reload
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
	xor	rdx, r15
	shr	r9
	and	r9, r10
	xor	r9, rax
	xor	r9, rsi
	xor	r9, r11
	mov	rax, qword ptr [rsp + 96]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r9
	jmp	.LBB1_107
.LBB1_37:
	mov	rcx, r14
	sub	rcx, r15
	xor	eax, eax
	cmp	rcx, 16
	jb	.LBB1_57
# %bb.38:
	mov	rdi, r14
	sub	rdi, qword ptr [rsp]            # 8-byte Folded Reload
	cmp	rdi, 16
	mov	r11, qword ptr [rsp + 32]       # 8-byte Reload
	jb	.LBB1_57
# %bb.39:
	mov	rsi, r14
	sub	rsi, rbp
	cmp	rsi, 16
	jb	.LBB1_57
# %bb.40:
	mov	r8, r14
	sub	r8, r11
	cmp	r8, 16
	jb	.LBB1_57
# %bb.41:
	mov	rdx, qword ptr [rsp + 24]       # 8-byte Reload
	mov	r9, rdx
	sub	r9, r15
	cmp	r9, 16
	jb	.LBB1_57
# %bb.42:
	mov	r10, rdx
	sub	r10, qword ptr [rsp]            # 8-byte Folded Reload
	cmp	r10, 16
	jb	.LBB1_57
# %bb.43:
	sub	rbp, rdx
	cmp	rbp, 16
	jb	.LBB1_57
# %bb.44:
	sub	r11, rdx
	cmp	r11, 16
	jb	.LBB1_57
# %bb.45:
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	lea	rdx, [8*rdx]
	cmp	rdx, 16
	jb	.LBB1_57
# %bb.46:
	cmp	r10, 16
	jb	.LBB1_57
# %bb.47:
	cmp	r9, 16
	jb	.LBB1_57
# %bb.48:
	cmp	r11, 16
	jb	.LBB1_57
# %bb.49:
	cmp	rbp, 16
	jb	.LBB1_57
# %bb.50:
	cmp	rdi, 16
	jb	.LBB1_57
# %bb.51:
	cmp	rcx, 16
	jb	.LBB1_57
# %bb.52:
	cmp	r8, 16
	jb	.LBB1_57
# %bb.53:
	cmp	rsi, 16
	jb	.LBB1_57
# %bb.54:
	mov	r9, qword ptr [rsp + 8]         # 8-byte Reload
	mov	rax, r9
	and	rax, -2
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	lea	rcx, [r10 + rdx]
	mov	r11, qword ptr [rsp]            # 8-byte Reload
	lea	rsi, [r11 + rdx]
	mov	r8, qword ptr [rsp + 24]        # 8-byte Reload
	add	rdx, r8
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_55:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_55
# %bb.56:
	cmp	r9, rax
	je	.LBB1_62
.LBB1_57:
	mov	rcx, rax
	or	rcx, 1
	test	r13b, 2
	je	.LBB1_59
# %bb.58:
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	add	rdx, rax
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rdx]
	xor	rsi, qword ptr [rdi + 8*rax]
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	qword ptr [rdi + 8*rax], rsi
	mov	rsi, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdx]
	xor	rdx, qword ptr [rsi + 8*rax]
	mov	qword ptr [r14 + 8*rax], rdx
	mov	rax, rcx
.LBB1_59:
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	cmp	rdx, rcx
	je	.LBB1_62
# %bb.60:
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	sub	rcx, rax
	mov	r8, qword ptr [rsp + 16]        # 8-byte Reload
	lea	rdx, [8*r8]
	lea	rdx, [rdx + 8*rax]
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rdx, [rdi + rdx + 8]
	mov	r10, qword ptr [rsp + 32]       # 8-byte Reload
	lea	rsi, [r10 + 8*rax + 8]
	lea	rdi, [rdi + 8*rax + 8]
	lea	r9, [rax + r8]
	lea	r8, [r10 + 8*r9 + 8]
	mov	r10, qword ptr [rsp]            # 8-byte Reload
	lea	r9, [r10 + 8*r9]
	add	r9, 8
	lea	rax, [r10 + 8*rax]
	add	rax, 8
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_61:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_61
.LBB1_62:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	lea	r12, [r14 + 8*rax]
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	cmp	rcx, rax
	mov	r15, qword ptr [rsp + 24]       # 8-byte Reload
	jae	.LBB1_64
# %bb.63:
	mov	rax, qword ptr [rsp]            # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r15 + 8*rcx], rax
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r14 + 8*rcx], rax
.LBB1_64:
	mov	rdi, r12
	mov	rsi, r15
	mov	rdx, r14
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rcx, r14
	mov	rbp, qword ptr [rsp + 80]       # 8-byte Reload
	mov	r8, rbp
	call	karatsuba
	mov	r10, qword ptr [rsp + 64]       # 8-byte Reload
	test	r10, r10
	mov	r8, qword ptr [rsp + 72]        # 8-byte Reload
	je	.LBB1_79
# %bb.65:
	cmp	r10, 10
	jb	.LBB1_66
# %bb.67:
	mov	rdx, r14
	shl	rdx, 4
	lea	rax, [rbx + rdx]
	cmp	r12, rax
	jae	.LBB1_70
# %bb.68:
	cmp	rbp, rbx
	jbe	.LBB1_70
.LBB1_66:
	xor	eax, eax
.LBB1_73:
	mov	edx, r10d
	sub	edx, eax
	mov	rcx, rax
	not	rcx
	add	rcx, r10
	and	rdx, 3
	je	.LBB1_76
# %bb.74:
	shl	rdx, 3
	.p2align	4, 0x90
.LBB1_75:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbx + 8*rax]
	xor	qword ptr [r12 + 8*rax], rsi
	inc	rax
	add	rdx, -8
	jne	.LBB1_75
.LBB1_76:
	cmp	rcx, 3
	jb	.LBB1_79
# %bb.77:
	mov	rcx, r14
	shl	rcx, 4
	add	rcx, r15
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_78:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_78
	jmp	.LBB1_79
.LBB1_70:
	mov	rcx, qword ptr [rsp + 48]       # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 2
	mov	rax, r10
	sub	rax, rcx
	add	rdx, r15
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_71:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_71
# %bb.72:
	test	rcx, rcx
	jne	.LBB1_73
.LBB1_79:
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	and	rax, -2
	je	.LBB1_93
# %bb.80:
	cmp	rax, 10
	jb	.LBB1_81
# %bb.82:
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	add	rdx, r14
	shl	rdx, 4
	lea	rcx, [rbx + rdx]
	cmp	r12, rcx
	jae	.LBB1_85
# %bb.83:
	add	rdx, r15
	cmp	r8, rdx
	jae	.LBB1_85
.LBB1_81:
	xor	ecx, ecx
.LBB1_88:
	mov	esi, eax
	sub	esi, ecx
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	and	rsi, 3
	je	.LBB1_90
	.p2align	4, 0x90
.LBB1_89:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r8 + 8*rcx]
	xor	qword ptr [r12 + 8*rcx], rdi
	inc	rcx
	dec	rsi
	jne	.LBB1_89
.LBB1_90:
	cmp	rdx, 3
	jb	.LBB1_93
# %bb.91:
	mov	rsi, r14
	shl	rsi, 4
	lea	rdx, [rbx + rsi]
	add	rdx, 24
	add	rsi, r15
	add	rsi, 24
	.p2align	4, 0x90
.LBB1_92:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_92
	jmp	.LBB1_93
.LBB1_85:
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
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
.LBB1_86:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_86
# %bb.87:
	test	r9, r9
	jne	.LBB1_88
.LBB1_93:
	test	r10, r10
	je	.LBB1_107
# %bb.94:
	cmp	r10, 10
	jb	.LBB1_95
# %bb.96:
	lea	rax, [rbx + 8*r14]
	cmp	rax, rbp
	jae	.LBB1_99
# %bb.97:
	lea	rax, [r14 + 2*r14]
	lea	rax, [rbx + 8*rax]
	cmp	r12, rax
	jae	.LBB1_99
.LBB1_95:
	xor	eax, eax
.LBB1_102:
	lea	rcx, [rax + 1]
	test	al, 1
	je	.LBB1_104
# %bb.103:
	mov	rdx, qword ptr [r12 + 8*rax]
	add	rax, r14
	xor	qword ptr [rbx + 8*rax], rdx
	mov	rax, rcx
.LBB1_104:
	cmp	r10, rcx
	je	.LBB1_107
# %bb.105:
	lea	rcx, [rbx + 8*r14]
	add	rcx, 8
	shl	r14, 4
	lea	rdx, [r14 + r15]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_106:                              # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rdx + 8*rax - 8]
	xor	qword ptr [rcx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rdx + 8*rax]
	xor	qword ptr [rcx + 8*rax], rsi
	add	rax, 2
	cmp	r10, rax
	jne	.LBB1_106
	jmp	.LBB1_107
.LBB1_99:
	mov	rcx, qword ptr [rsp + 48]       # 8-byte Reload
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
.LBB1_100:                              # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_100
# %bb.101:
	test	rdi, rdi
	jne	.LBB1_102
.LBB1_107:
	add	rsp, 152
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
