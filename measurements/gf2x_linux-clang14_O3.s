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
	mov	r15, rdx
	mov	r12, rsi
	mov	rbx, rdi
	cmp	rcx, 1
	jne	.LBB1_33
# %bb.1:
	mov	qword ptr [rsp + 72], rbx       # 8-byte Spill
	mov	rcx, qword ptr [r12]
	mov	rax, qword ptr [r15]
	movabs	rdx, 1152921504606846975
	mov	qword ptr [rsp + 64], rax       # 8-byte Spill
	and	rdx, rax
	lea	r8, [rdx + rdx]
	mov	rdi, r8
	xor	rdi, rdx
	lea	r10, [4*rdx]
	mov	rbp, r10
	xor	rbp, rdx
	lea	r14, [rdi + rdi]
	mov	rbx, r14
	xor	rbx, rdx
	lea	r15, [8*rdx]
	mov	rsi, r15
	xor	rsi, rdx
	mov	r12, rbp
	add	r12, rbp
	mov	qword ptr [rsp + 16], r12       # 8-byte Spill
	xor	r12, rdx
	lea	r13, [4*rdi]
	mov	qword ptr [rsp + 40], r13       # 8-byte Spill
	xor	r13, rdx
	lea	r9, [rbx + rbx]
	mov	qword ptr [rsp], r9             # 8-byte Spill
	xor	r9, rdx
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	cmp	rcx, 1
	mov	eax, 0
	mov	qword ptr [rsp + 56], rdx       # 8-byte Spill
	cmove	rax, rdx
	cmp	rcx, 2
	mov	edx, 0
	mov	qword ptr [rsp + 48], r8        # 8-byte Spill
	cmove	rdx, r8
	xor	rdx, rax
	cmp	rcx, 3
	mov	eax, 0
	mov	qword ptr [rsp + 32], rdi       # 8-byte Spill
	cmove	rax, rdi
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
	cmp	rcx, 4
	mov	r11d, 0
	mov	qword ptr [rsp + 144], r10      # 8-byte Spill
	cmove	r11, r10
	cmp	rcx, 5
	mov	edi, 0
	mov	qword ptr [rsp + 136], rbp      # 8-byte Spill
	cmove	rdi, rbp
	cmp	rcx, 6
	mov	r10d, 0
	mov	qword ptr [rsp + 128], r14      # 8-byte Spill
	cmove	r10, r14
	cmp	rcx, 7
	mov	r8d, 0
	mov	qword ptr [rsp + 120], rbx      # 8-byte Spill
	cmove	r8, rbx
	cmp	rcx, 8
	mov	eax, 0
	mov	qword ptr [rsp + 112], r15      # 8-byte Spill
	cmove	rax, r15
	cmp	rcx, 9
	mov	ebp, 0
	mov	qword ptr [rsp + 104], rsi      # 8-byte Spill
	cmove	rbp, rsi
	cmp	rcx, 10
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 16]       # 8-byte Folded Reload
	cmp	rcx, 11
	mov	r15d, 0
	mov	qword ptr [rsp + 96], r12       # 8-byte Spill
	cmove	r15, r12
	cmp	rcx, 12
	mov	esi, 0
	cmove	rsi, qword ptr [rsp + 40]       # 8-byte Folded Reload
	cmp	rcx, 13
	mov	ebx, 0
	mov	qword ptr [rsp + 88], r13       # 8-byte Spill
	cmove	rbx, r13
	cmp	rcx, 14
	mov	r12d, 0
	cmove	r12, qword ptr [rsp]            # 8-byte Folded Reload
	cmp	rcx, 15
	mov	ecx, 0
	mov	qword ptr [rsp + 80], r9        # 8-byte Spill
	cmove	rcx, r9
	xor	rax, r11
	xor	rax, rdx
	xor	rdi, qword ptr [rsp + 8]        # 8-byte Folded Reload
	xor	rdi, rax
	xor	rbp, r10
	xor	rbp, rdi
	xor	edi, edi
	xor	rsi, r14
	xor	rsi, r8
	xor	rsi, rbp
	xor	rbx, r15
	xor	rbx, r12
	xor	rbx, rsi
	xor	rbx, rcx
	mov	edx, 60
	xor	r15d, r15d
	jmp	.LBB1_3
	.p2align	4, 0x90
.LBB1_2:                                #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, rax
	xor	r13, rbp
	mov	rax, r13
	mov	ecx, edi
	shl	rax, cl
	mov	ecx, edx
	shr	r13, cl
	xor	rbx, rax
	xor	r15, r13
	add	rdx, -4
	cmp	rdi, 60
	jae	.LBB1_36
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	add	rdi, 4
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	ecx, edi
	shr	rsi, cl
	and	esi, 15
	mov	rbp, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 1
	je	.LBB1_4
# %bb.23:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebp, ebp
	mov	qword ptr [rsp + 8], rdi        # 8-byte Spill
	mov	r13, qword ptr [rsp + 48]       # 8-byte Reload
	cmp	rsi, 2
	jne	.LBB1_24
.LBB1_5:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rdi, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rsi, 3
	je	.LBB1_6
.LBB1_25:                               #   in Loop: Header=BB1_3 Depth=1
	xor	edi, edi
	mov	r10, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 4
	jne	.LBB1_26
.LBB1_7:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rcx, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 5
	je	.LBB1_8
.LBB1_27:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ecx, ecx
	mov	r8, qword ptr [rsp + 128]       # 8-byte Reload
	cmp	rsi, 6
	jne	.LBB1_28
.LBB1_9:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r11, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 7
	je	.LBB1_10
.LBB1_29:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r11d, r11d
	mov	r12, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 8
	jne	.LBB1_30
.LBB1_11:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rax, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 9
	je	.LBB1_12
.LBB1_31:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	cmp	rsi, 10
	jne	.LBB1_32
.LBB1_13:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r9, qword ptr [rsp + 96]        # 8-byte Reload
	cmp	rsi, 11
	je	.LBB1_15
.LBB1_14:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r9d, r9d
.LBB1_15:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r13, rbp
	xor	rdi, r10
	xor	rcx, r8
	xor	r12, rax
	mov	rbp, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rsi, 12
	je	.LBB1_17
# %bb.16:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebp, ebp
.LBB1_17:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r13, rdi
	xor	rcx, r11
	xor	r12, r14
	mov	rax, qword ptr [rsp + 88]       # 8-byte Reload
	cmp	rsi, 13
	je	.LBB1_19
# %bb.18:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
.LBB1_19:                               #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, rax
	xor	r13, rcx
	xor	r12, r9
	mov	rax, qword ptr [rsp]            # 8-byte Reload
	cmp	rsi, 14
	mov	rdi, qword ptr [rsp + 8]        # 8-byte Reload
	je	.LBB1_21
# %bb.20:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
.LBB1_21:                               #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, rax
	xor	r13, r12
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_2
# %bb.22:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	jmp	.LBB1_2
	.p2align	4, 0x90
.LBB1_4:                                #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 8], rdi        # 8-byte Spill
	mov	r13, qword ptr [rsp + 48]       # 8-byte Reload
	cmp	rsi, 2
	je	.LBB1_5
.LBB1_24:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r13d, r13d
	mov	rdi, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rsi, 3
	jne	.LBB1_25
.LBB1_6:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r10, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 4
	je	.LBB1_7
.LBB1_26:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r10d, r10d
	mov	rcx, qword ptr [rsp + 136]      # 8-byte Reload
	cmp	rsi, 5
	jne	.LBB1_27
.LBB1_8:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r8, qword ptr [rsp + 128]       # 8-byte Reload
	cmp	rsi, 6
	je	.LBB1_9
.LBB1_28:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8d, r8d
	mov	r11, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 7
	jne	.LBB1_29
.LBB1_10:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r12, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 8
	je	.LBB1_11
.LBB1_30:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r12d, r12d
	mov	rax, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 9
	jne	.LBB1_31
.LBB1_12:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	cmp	rsi, 10
	je	.LBB1_13
.LBB1_32:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r14d, r14d
	mov	r9, qword ptr [rsp + 96]        # 8-byte Reload
	cmp	rsi, 11
	jne	.LBB1_14
	jmp	.LBB1_15
.LBB1_33:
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
	mov	qword ptr [rsp + 40], rcx       # 8-byte Spill
	lea	rcx, [rbx + 8*rcx]
	mov	qword ptr [rsp + 24], rcx       # 8-byte Spill
	mov	rbp, r13
	shl	rbp, 5
	add	rbp, r8
	lea	rcx, [r12 + 8*r13]
	mov	qword ptr [rsp], rcx            # 8-byte Spill
	lea	rcx, [r15 + 8*r13]
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
	mov	rdi, rbx
	mov	rsi, r12
	mov	rdx, r15
	mov	rcx, r13
	mov	r8, rbp
	mov	qword ptr [rsp + 8], r9         # 8-byte Spill
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	call	karatsuba
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rsi, qword ptr [rsp]            # 8-byte Reload
	mov	rdx, qword ptr [rsp + 48]       # 8-byte Reload
	mov	rcx, r14
	mov	qword ptr [rsp], rbp            # 8-byte Spill
	mov	r8, rbp
	call	karatsuba
	mov	rdx, qword ptr [rsp + 56]       # 8-byte Reload
	mov	r10, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rcx, r13
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	test	r10, r10
	je	.LBB1_41
# %bb.34:
	mov	r8, rbx
	cmp	r14, 1
	jne	.LBB1_37
# %bb.35:
	xor	eax, eax
	jmp	.LBB1_39
.LBB1_36:
	mov	r9, qword ptr [rsp + 64]        # 8-byte Reload
	mov	rdx, r9
	shr	rdx, 60
	and	edx, 1
	neg	rdx
	mov	rsi, r9
	shr	rsi, 61
	and	esi, 1
	neg	rsi
	mov	rcx, r9
	shr	rcx, 62
	and	ecx, 1
	neg	rcx
	sar	r9, 63
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, rdi
	shl	rax, 60
	and	rax, rdx
	mov	r8, rdi
	shr	r8, 4
	and	r8, rdx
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
	and	rcx, r9
	xor	rcx, rax
	xor	rcx, rsi
	xor	rcx, rbx
	shr	rdi
	and	rdi, r9
	xor	rdi, r8
	xor	rdi, rdx
	xor	rdi, r15
	mov	rax, qword ptr [rsp + 72]       # 8-byte Reload
	mov	qword ptr [rax], rcx
	mov	qword ptr [rax + 8], rdi
	jmp	.LBB1_86
.LBB1_37:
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
.LBB1_38:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_38
.LBB1_39:
	test	r10b, 2
	mov	rbx, r8
	je	.LBB1_41
# %bb.40:
	lea	rdi, [rax + rcx]
	mov	rbp, qword ptr [r12 + 8*rdi]
	xor	rbp, qword ptr [r12 + 8*rax]
	mov	qword ptr [rsi + 8*rax], rbp
	mov	rdi, qword ptr [r15 + 8*rdi]
	xor	rdi, qword ptr [r15 + 8*rax]
	mov	qword ptr [rdx + 8*rax], rdi
.LBB1_41:
	lea	r13, [rdx + 8*rcx]
	cmp	r14, rcx
	jae	.LBB1_43
# %bb.42:
	mov	rax, qword ptr [r12 + 8*r14]
	mov	qword ptr [rsi + 8*r14], rax
	mov	rax, qword ptr [r15 + 8*r14]
	mov	qword ptr [rdx + 8*r14], rax
.LBB1_43:
	mov	rdi, r13
	mov	r14, rcx
	mov	r15, qword ptr [rsp]            # 8-byte Reload
	mov	r8, r15
	call	karatsuba
	mov	r8, qword ptr [rsp + 8]         # 8-byte Reload
	mov	rbp, qword ptr [rsp + 40]       # 8-byte Reload
	test	rbp, rbp
	mov	r10, qword ptr [rsp + 24]       # 8-byte Reload
	mov	r11, qword ptr [rsp + 16]       # 8-byte Reload
	je	.LBB1_58
# %bb.44:
	cmp	rbp, 4
	jb	.LBB1_45
# %bb.46:
	cmp	r13, r10
	jae	.LBB1_49
# %bb.47:
	cmp	r15, rbx
	jbe	.LBB1_49
.LBB1_45:
	xor	eax, eax
.LBB1_52:
	mov	edx, ebp
	sub	edx, eax
	mov	rcx, rax
	not	rcx
	add	rcx, rbp
	and	rdx, 3
	je	.LBB1_55
# %bb.53:
	shl	rdx, 3
	.p2align	4, 0x90
.LBB1_54:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbx + 8*rax]
	xor	qword ptr [r13 + 8*rax], rsi
	add	rax, 1
	add	rdx, -8
	jne	.LBB1_54
.LBB1_55:
	cmp	rcx, 3
	jb	.LBB1_58
# %bb.56:
	lea	rcx, [r8 + 8*rbp]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_57:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_57
	jmp	.LBB1_58
.LBB1_49:
	mov	rcx, qword ptr [rsp + 32]       # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 2
	mov	rax, rbp
	sub	rax, rcx
	lea	rdx, [r8 + 8*rbp]
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_50:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_50
# %bb.51:
	test	rcx, rcx
	jne	.LBB1_52
.LBB1_58:
	mov	rax, r11
	and	rax, -2
	mov	r9, r14
	je	.LBB1_72
# %bb.59:
	cmp	rax, 4
	jb	.LBB1_60
# %bb.61:
	lea	rcx, [rax + rbp]
	lea	rdx, [rbx + 8*rcx]
	cmp	r13, rdx
	jae	.LBB1_64
# %bb.62:
	lea	rcx, [r8 + 8*rcx]
	cmp	r10, rcx
	jae	.LBB1_64
.LBB1_60:
	xor	ecx, ecx
.LBB1_67:
	mov	esi, eax
	sub	esi, ecx
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	and	rsi, 3
	je	.LBB1_69
	.p2align	4, 0x90
.LBB1_68:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r10 + 8*rcx]
	xor	qword ptr [r13 + 8*rcx], rdi
	add	rcx, 1
	add	rsi, -1
	jne	.LBB1_68
.LBB1_69:
	cmp	rdx, 3
	jb	.LBB1_72
# %bb.70:
	lea	rdx, [rbx + 8*rbp]
	add	rdx, 24
	lea	rsi, [r8 + 8*rbp]
	add	rsi, 24
	.p2align	4, 0x90
.LBB1_71:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_71
	jmp	.LBB1_72
.LBB1_64:
	and	r11d, 2
	mov	rcx, rax
	sub	rcx, r11
	lea	rdx, [r8 + 8*rbp]
	add	rdx, 16
	lea	rsi, [rbx + 8*rbp]
	add	rsi, 16
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_65:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_65
# %bb.66:
	test	r11, r11
	jne	.LBB1_67
.LBB1_72:
	test	rbp, rbp
	je	.LBB1_86
# %bb.73:
	cmp	rbp, 4
	jb	.LBB1_74
# %bb.75:
	lea	rax, [rbx + 8*r9]
	cmp	rax, r15
	jae	.LBB1_78
# %bb.76:
	lea	rax, [r9 + 2*r9]
	lea	rax, [rbx + 8*rax]
	cmp	r13, rax
	jae	.LBB1_78
.LBB1_74:
	xor	eax, eax
.LBB1_81:
	lea	rcx, [rax + 1]
	test	al, 1
	je	.LBB1_83
# %bb.82:
	mov	rdx, qword ptr [r13 + 8*rax]
	add	rax, r9
	xor	qword ptr [rbx + 8*rax], rdx
	mov	rax, rcx
.LBB1_83:
	cmp	rbp, rcx
	je	.LBB1_86
# %bb.84:
	lea	rcx, [r8 + 8*rbp]
	add	rcx, 8
	lea	rdx, [rbx + 8*r9]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_85:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rcx + 8*rax - 8]
	xor	qword ptr [rdx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rcx + 8*rax]
	xor	qword ptr [rdx + 8*rax], rsi
	add	rax, 2
	cmp	rbp, rax
	jne	.LBB1_85
	jmp	.LBB1_86
.LBB1_78:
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
.LBB1_79:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_79
# %bb.80:
	test	rdi, rdi
	jne	.LBB1_81
.LBB1_86:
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
	.ident	"Debian clang version 14.0.6"
	.section	".note.GNU-stack","",@progbits
	.addrsig
