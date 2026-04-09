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
	cmp	rcx, 1
	mov	qword ptr [rsp + 80], rdi       # 8-byte Spill
	jne	.LBB1_33
# %bb.1:
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	movabs	rdx, 1152921504606846975
	mov	qword ptr [rsp + 88], rax       # 8-byte Spill
	and	rdx, rax
	lea	rsi, [rdx + rdx]
	mov	rdi, rsi
	xor	rdi, rdx
	lea	r10, [4*rdx]
	mov	rbp, r10
	xor	rbp, rdx
	lea	r8, [rdi + rdi]
	mov	rbx, r8
	xor	rbx, rdx
	lea	r11, [8*rdx]
	mov	r12, r11
	xor	r12, rdx
	mov	r13, rbp
	add	r13, rbp
	mov	qword ptr [rsp + 32], r13       # 8-byte Spill
	xor	r13, rdx
	lea	r9, [4*rdi]
	mov	qword ptr [rsp + 24], r9        # 8-byte Spill
	xor	r9, rdx
	lea	r14, [rbx + rbx]
	mov	qword ptr [rsp + 16], r14       # 8-byte Spill
	xor	r14, rdx
	mov	qword ptr [rsp], rcx            # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	cmp	rcx, 1
	mov	eax, 0
	mov	qword ptr [rsp + 72], rdx       # 8-byte Spill
	cmove	rax, rdx
	cmp	rcx, 2
	mov	edx, 0
	mov	qword ptr [rsp + 64], rsi       # 8-byte Spill
	cmove	rdx, rsi
	xor	rdx, rax
	cmp	rcx, 3
	mov	eax, 0
	mov	qword ptr [rsp + 56], rdi       # 8-byte Spill
	cmove	rax, rdi
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
	cmp	rcx, 4
	mov	r15d, 0
	mov	qword ptr [rsp + 48], r10       # 8-byte Spill
	cmove	r15, r10
	cmp	rcx, 5
	mov	edi, 0
	mov	qword ptr [rsp + 40], rbp       # 8-byte Spill
	cmove	rdi, rbp
	cmp	rcx, 6
	mov	r10d, 0
	mov	qword ptr [rsp + 144], r8       # 8-byte Spill
	cmove	r10, r8
	cmp	rcx, 7
	mov	ebp, 0
	mov	qword ptr [rsp + 136], rbx      # 8-byte Spill
	cmove	rbp, rbx
	cmp	rcx, 8
	mov	eax, 0
	mov	qword ptr [rsp + 128], r11      # 8-byte Spill
	cmove	rax, r11
	cmp	rcx, 9
	mov	esi, 0
	mov	qword ptr [rsp + 120], r12      # 8-byte Spill
	cmove	rsi, r12
	cmp	rcx, 10
	mov	r12d, 0
	cmove	r12, qword ptr [rsp + 32]       # 8-byte Folded Reload
	cmp	rcx, 11
	mov	r8d, 0
	mov	qword ptr [rsp + 112], r13      # 8-byte Spill
	cmove	r8, r13
	cmp	rcx, 12
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	rcx, 13
	mov	r11d, 0
	mov	qword ptr [rsp + 104], r9       # 8-byte Spill
	cmove	r11, r9
	cmp	rcx, 14
	mov	r9d, 0
	cmove	r9, qword ptr [rsp + 16]        # 8-byte Folded Reload
	cmp	rcx, 15
	mov	ecx, 0
	mov	qword ptr [rsp + 96], r14       # 8-byte Spill
	cmove	rcx, r14
	xor	rax, r15
	xor	rax, rdx
	xor	rdi, qword ptr [rsp + 8]        # 8-byte Folded Reload
	xor	rdi, rax
	xor	rsi, r10
	xor	rsi, rdi
	xor	edi, edi
	xor	rbx, r12
	xor	rbx, rbp
	xor	rbx, rsi
	xor	r11, r8
	xor	r11, r9
	xor	r11, rbx
	xor	r11, rcx
	mov	edx, 60
	xor	r10d, r10d
	jmp	.LBB1_3
	.p2align	4, 0x90
.LBB1_2:                                #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, rax
	xor	r15, rbp
	mov	rax, r15
	mov	ecx, edi
	shl	rax, cl
	mov	ecx, edx
	shr	r15, cl
	xor	r11, rax
	xor	r10, r15
	add	rdx, -4
	cmp	rdi, 60
	jae	.LBB1_41
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	add	rdi, 4
	mov	rsi, qword ptr [rsp]            # 8-byte Reload
	mov	ecx, edi
	shr	rsi, cl
	and	esi, 15
	mov	rbp, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 1
	je	.LBB1_4
# %bb.23:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebp, ebp
	mov	qword ptr [rsp + 8], rdi        # 8-byte Spill
	mov	r15, qword ptr [rsp + 64]       # 8-byte Reload
	cmp	rsi, 2
	jne	.LBB1_24
.LBB1_5:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rdi, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 3
	je	.LBB1_6
.LBB1_25:                               #   in Loop: Header=BB1_3 Depth=1
	xor	edi, edi
	mov	r9, qword ptr [rsp + 48]        # 8-byte Reload
	cmp	rsi, 4
	jne	.LBB1_26
.LBB1_7:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rsi, 5
	je	.LBB1_8
.LBB1_27:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ecx, ecx
	mov	r12, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 6
	jne	.LBB1_28
.LBB1_9:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r14, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 7
	je	.LBB1_10
.LBB1_29:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r14d, r14d
	mov	rbx, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 8
	jne	.LBB1_30
.LBB1_11:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rax, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 9
	je	.LBB1_12
.LBB1_31:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	cmp	rsi, 10
	jne	.LBB1_32
.LBB1_13:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r13, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 11
	je	.LBB1_15
.LBB1_14:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r13d, r13d
.LBB1_15:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r15, rbp
	xor	rdi, r9
	xor	rcx, r12
	xor	rbx, rax
	mov	rbp, qword ptr [rsp + 24]       # 8-byte Reload
	cmp	rsi, 12
	je	.LBB1_17
# %bb.16:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebp, ebp
.LBB1_17:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r15, rdi
	xor	rcx, r14
	xor	rbx, r8
	mov	rax, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 13
	je	.LBB1_19
# %bb.18:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
.LBB1_19:                               #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, rax
	xor	r15, rcx
	xor	rbx, r13
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	cmp	rsi, 14
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	je	.LBB1_21
# %bb.20:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
.LBB1_21:                               #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, rax
	xor	r15, rbx
	mov	rax, qword ptr [rsp + 96]       # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_2
# %bb.22:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	jmp	.LBB1_2
	.p2align	4, 0x90
.LBB1_4:                                #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 8], rdi        # 8-byte Spill
	mov	r15, qword ptr [rsp + 64]       # 8-byte Reload
	cmp	rsi, 2
	je	.LBB1_5
.LBB1_24:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r15d, r15d
	mov	rdi, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 3
	jne	.LBB1_25
.LBB1_6:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r9, qword ptr [rsp + 48]        # 8-byte Reload
	cmp	rsi, 4
	je	.LBB1_7
.LBB1_26:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r9d, r9d
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rsi, 5
	jne	.LBB1_27
.LBB1_8:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r12, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 6
	je	.LBB1_9
.LBB1_28:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r12d, r12d
	mov	r14, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 7
	jne	.LBB1_29
.LBB1_10:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rbx, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 8
	je	.LBB1_11
.LBB1_30:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebx, ebx
	mov	rax, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 9
	jne	.LBB1_31
.LBB1_12:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	cmp	rsi, 10
	je	.LBB1_13
.LBB1_32:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8d, r8d
	mov	r13, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 11
	jne	.LBB1_14
	jmp	.LBB1_15
.LBB1_33:
	mov	r15, rcx
	shr	r15
	lea	r13, [rcx + 1]
	mov	qword ptr [rsp], rcx            # 8-byte Spill
	mov	r12, r13
	shr	r12
	lea	rax, [r8 + 8*r12]
	mov	qword ptr [rsp + 48], rax       # 8-byte Spill
	mov	qword ptr [rsp + 40], r13       # 8-byte Spill
	and	r13, -2
	mov	qword ptr [rsp + 56], r13       # 8-byte Spill
	lea	rbx, [rdi + 8*r13]
	mov	rbp, r12
	shl	rbp, 5
	mov	qword ptr [rsp + 8], r8         # 8-byte Spill
	add	rbp, r8
	lea	r14, [rsi + 8*r12]
	lea	r13, [rdx + 8*r12]
	mov	qword ptr [rsp + 16], rsi       # 8-byte Spill
	mov	qword ptr [rsp + 24], rdx       # 8-byte Spill
	mov	rcx, r12
	mov	r8, rbp
	call	karatsuba
	mov	qword ptr [rsp + 64], rbx       # 8-byte Spill
	mov	rdi, rbx
	mov	rbx, r14
	mov	rsi, r14
	mov	r14, r13
	mov	rdx, r13
	mov	qword ptr [rsp + 32], r15       # 8-byte Spill
	mov	rcx, r15
	mov	r15, qword ptr [rsp + 48]       # 8-byte Reload
	mov	qword ptr [rsp + 72], rbp       # 8-byte Spill
	mov	r8, rbp
	call	karatsuba
	mov	rcx, r12
	mov	r12, qword ptr [rsp]            # 8-byte Reload
	test	r12, r12
	je	.LBB1_65
# %bb.34:
	cmp	r12, 100
	jae	.LBB1_42
# %bb.35:
	xor	r9d, r9d
.LBB1_36:
	mov	rax, r9
	or	rax, 1
	test	r12b, 2
	je	.LBB1_38
# %bb.37:
	lea	rdi, [r9 + rcx]
	mov	rsi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdi]
	xor	rdx, qword ptr [rsi + 8*r9]
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	qword ptr [rsi + 8*r9], rdx
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdi]
	xor	rdx, qword ptr [rsi + 8*r9]
	mov	qword ptr [r15 + 8*r9], rdx
	mov	r9, rax
.LBB1_38:
	mov	rdx, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rdx, rax
	je	.LBB1_65
# %bb.39:
	mov	r8, qword ptr [rsp + 32]        # 8-byte Reload
	sub	r8, r9
	lea	rax, [8*rcx]
	lea	rax, [rax + 8*r9]
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	lea	r10, [rdx + rax]
	add	r10, 8
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	lea	r11, [rsi + 8*r9 + 8]
	lea	rdi, [rdx + 8*r9 + 8]
	lea	rax, [r9 + rcx]
	lea	rbx, [rsi + 8*rax + 8]
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	lea	rax, [rdx + 8*rax]
	add	rax, 8
	lea	rbp, [rdx + 8*r9]
	add	rbp, 8
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_40:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_40
	jmp	.LBB1_65
.LBB1_41:
	mov	rax, qword ptr [rsp + 88]       # 8-byte Reload
	lea	rdx, [8*rax]
	sar	rdx, 63
	lea	rsi, [4*rax]
	sar	rsi, 63
	lea	rdi, [rax + rax]
	sar	rdi, 63
	sar	rax, 63
	mov	rcx, qword ptr [rsp]            # 8-byte Reload
	mov	rbx, rcx
	shl	rbx, 60
	and	rbx, rdx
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
	and	rdi, rax
	xor	rdi, rbx
	xor	rdi, rsi
	xor	rdi, r11
	shr	rcx
	and	rcx, rax
	xor	rcx, r8
	xor	rcx, rdx
	xor	rcx, r10
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	mov	qword ptr [rax], rdi
	mov	qword ptr [rax + 8], rcx
	jmp	.LBB1_110
.LBB1_42:
	mov	r8, r15
	sub	r8, rbx
	xor	r9d, r9d
	cmp	r8, 16
	jb	.LBB1_124
# %bb.43:
	mov	r12, r15
	mov	r13, qword ptr [rsp + 16]       # 8-byte Reload
	sub	r12, r13
	cmp	r12, 16
	mov	rdx, qword ptr [rsp + 8]        # 8-byte Reload
	mov	r10, qword ptr [rsp + 24]       # 8-byte Reload
	jb	.LBB1_124
# %bb.44:
	mov	r11, r15
	sub	r11, r14
	cmp	r11, 16
	jb	.LBB1_124
# %bb.45:
	mov	rdi, r15
	sub	rdi, r10
	cmp	rdi, 16
	jb	.LBB1_124
# %bb.46:
	mov	rax, rdx
	sub	rax, rbx
	cmp	rax, 16
	jb	.LBB1_124
# %bb.47:
	mov	rbp, rdx
	sub	rbp, r13
	cmp	rbp, 16
	jb	.LBB1_124
# %bb.48:
	sub	r14, rdx
	cmp	r14, 16
	jb	.LBB1_124
# %bb.49:
	mov	rbx, r10
	sub	rbx, rdx
	cmp	rbx, 16
	jb	.LBB1_124
# %bb.50:
	lea	r10, [8*rcx]
	cmp	r10, 16
	jb	.LBB1_124
# %bb.51:
	cmp	rbp, 16
	jb	.LBB1_124
# %bb.52:
	cmp	rax, 16
	jb	.LBB1_124
# %bb.53:
	cmp	rbx, 16
	jb	.LBB1_124
# %bb.54:
	cmp	r14, 16
	jb	.LBB1_124
# %bb.55:
	cmp	r12, 16
	jb	.LBB1_124
# %bb.56:
	cmp	r8, 16
	mov	r12, qword ptr [rsp]            # 8-byte Reload
	jb	.LBB1_36
# %bb.57:
	cmp	rdi, 16
	jb	.LBB1_36
# %bb.58:
	cmp	r11, 16
	jb	.LBB1_36
# %bb.59:
	mov	r11, qword ptr [rsp + 32]       # 8-byte Reload
	mov	r9, r11
	and	r9, -2
	lea	rax, [r9 - 2]
	mov	r8, rax
	shr	r8
	inc	r8
	test	rax, rax
	je	.LBB1_111
# %bb.60:
	mov	rsi, r8
	and	rsi, -2
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rdi, [rax + r10]
	add	rdi, 16
	mov	rbp, qword ptr [rsp + 16]       # 8-byte Reload
	lea	rdx, [rbp + r10 + 16]
	mov	r14, qword ptr [rsp + 8]        # 8-byte Reload
	lea	rbx, [r14 + r10]
	add	rbx, 16
	mov	r10, rax
	xor	eax, eax
	.p2align	4, 0x90
.LBB1_61:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_61
# %bb.62:
	test	r8b, 1
	je	.LBB1_64
.LBB1_63:
	movups	xmm0, xmmword ptr [rbp + 8*rax]
	lea	rdx, [rax + rcx]
	movups	xmm1, xmmword ptr [rbp + 8*rdx]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r14 + 8*rax], xmm1
	movups	xmm0, xmmword ptr [r10 + 8*rax]
	movups	xmm1, xmmword ptr [r10 + 8*rdx]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r15 + 8*rax], xmm1
.LBB1_64:
	cmp	r11, r9
	jne	.LBB1_36
.LBB1_65:
	lea	r12, [r15 + 8*rcx]
	mov	rdx, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rdx, rcx
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	jae	.LBB1_67
# %bb.66:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rdx]
	mov	qword ptr [rsi + 8*rdx], rax
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rdx]
	mov	qword ptr [r15 + 8*rdx], rax
.LBB1_67:
	mov	rdi, r12
	mov	rdx, r15
	mov	rbx, rcx
	mov	r14, qword ptr [rsp + 72]       # 8-byte Reload
	mov	r8, r14
	call	karatsuba
	mov	r8, qword ptr [rsp + 8]         # 8-byte Reload
	mov	r11, qword ptr [rsp + 56]       # 8-byte Reload
	test	r11, r11
	mov	rbp, qword ptr [rsp + 80]       # 8-byte Reload
	mov	r9, qword ptr [rsp + 64]        # 8-byte Reload
	je	.LBB1_82
# %bb.68:
	cmp	r11, 10
	jb	.LBB1_69
# %bb.70:
	mov	rdx, rbx
	shl	rdx, 4
	lea	rax, [rdx + rbp]
	cmp	r12, rax
	jae	.LBB1_73
# %bb.71:
	cmp	r14, rbp
	jbe	.LBB1_73
.LBB1_69:
	xor	eax, eax
.LBB1_76:
	mov	edx, r11d
	sub	edx, eax
	mov	rcx, rax
	not	rcx
	add	rcx, r11
	and	rdx, 3
	je	.LBB1_79
# %bb.77:
	shl	rdx, 3
	.p2align	4, 0x90
.LBB1_78:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbp + 8*rax]
	xor	qword ptr [r12 + 8*rax], rsi
	inc	rax
	add	rdx, -8
	jne	.LBB1_78
.LBB1_79:
	cmp	rcx, 3
	jb	.LBB1_82
# %bb.80:
	mov	rcx, rbx
	shl	rcx, 4
	add	rcx, r8
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_81:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_81
	jmp	.LBB1_82
.LBB1_73:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 2
	mov	rax, r11
	sub	rax, rcx
	add	rdx, r8
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_74:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_74
# %bb.75:
	test	rcx, rcx
	jne	.LBB1_76
.LBB1_82:
	mov	rax, qword ptr [rsp]            # 8-byte Reload
	and	rax, -2
	je	.LBB1_96
# %bb.83:
	cmp	rax, 10
	jb	.LBB1_84
# %bb.85:
	mov	rdx, qword ptr [rsp + 32]       # 8-byte Reload
	add	rdx, rbx
	shl	rdx, 4
	lea	rcx, [rdx + rbp]
	cmp	r12, rcx
	jae	.LBB1_88
# %bb.86:
	add	rdx, r8
	cmp	r9, rdx
	jae	.LBB1_88
.LBB1_84:
	xor	ecx, ecx
.LBB1_91:
	mov	esi, eax
	sub	esi, ecx
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	and	rsi, 3
	je	.LBB1_93
	.p2align	4, 0x90
.LBB1_92:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r9 + 8*rcx]
	xor	qword ptr [r12 + 8*rcx], rdi
	inc	rcx
	dec	rsi
	jne	.LBB1_92
.LBB1_93:
	cmp	rdx, 3
	jb	.LBB1_96
# %bb.94:
	mov	rsi, rbx
	shl	rsi, 4
	lea	rdx, [rsi + rbp]
	add	rdx, 24
	add	rsi, r8
	add	rsi, 24
	.p2align	4, 0x90
.LBB1_95:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_95
	jmp	.LBB1_96
.LBB1_88:
	mov	rdx, qword ptr [rsp]            # 8-byte Reload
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
.LBB1_89:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_89
# %bb.90:
	test	r10, r10
	jne	.LBB1_91
.LBB1_96:
	test	r11, r11
	je	.LBB1_110
# %bb.97:
	cmp	r11, 10
	jb	.LBB1_98
# %bb.99:
	lea	rax, [8*rbx]
	add	rax, rbp
	cmp	rax, r14
	jae	.LBB1_102
# %bb.100:
	lea	rax, [rbx + 2*rbx]
	lea	rax, [8*rax]
	add	rax, rbp
	cmp	r12, rax
	jae	.LBB1_102
.LBB1_98:
	xor	eax, eax
.LBB1_105:
	lea	rcx, [rax + 1]
	test	al, 1
	je	.LBB1_107
# %bb.106:
	mov	rdx, qword ptr [r12 + 8*rax]
	add	rax, rbx
	xor	qword ptr [rbp + 8*rax], rdx
	mov	rax, rcx
.LBB1_107:
	cmp	r11, rcx
	je	.LBB1_110
# %bb.108:
	lea	rcx, [8*rbx + 8]
	add	rcx, rbp
	shl	rbx, 4
	lea	rdx, [rbx + r8]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_109:                              # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rdx + 8*rax - 8]
	xor	qword ptr [rcx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rdx + 8*rax]
	xor	qword ptr [rcx + 8*rax], rsi
	add	rax, 2
	cmp	r11, rax
	jne	.LBB1_109
	jmp	.LBB1_110
.LBB1_102:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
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
.LBB1_103:                              # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_103
# %bb.104:
	test	rdi, rdi
	jne	.LBB1_105
.LBB1_110:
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
.LBB1_111:
	.cfi_def_cfa_offset 208
	xor	eax, eax
	mov	r14, qword ptr [rsp + 8]        # 8-byte Reload
	mov	r10, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rbp, qword ptr [rsp + 16]       # 8-byte Reload
	test	r8b, 1
	jne	.LBB1_63
	jmp	.LBB1_64
.LBB1_124:
	mov	r12, qword ptr [rsp]            # 8-byte Reload
	jmp	.LBB1_36
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 15.0.7"
	.section	".note.GNU-stack","",@progbits
	.addrsig
