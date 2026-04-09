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
	jne	.LBB1_33
# %bb.1:
	mov	qword ptr [rsp + 96], rbx       # 8-byte Spill
	mov	rax, qword ptr [rsi]
	mov	rcx, qword ptr [rdx]
	movabs	rsi, 1152921504606846975
	mov	qword ptr [rsp + 88], rcx       # 8-byte Spill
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
	mov	qword ptr [rsp + 40], rbp       # 8-byte Spill
	xor	rbp, rsi
	lea	r10, [4*r8]
	mov	qword ptr [rsp + 56], r10       # 8-byte Spill
	xor	r10, rsi
	lea	r13, [r14 + r14]
	mov	qword ptr [rsp + 32], r13       # 8-byte Spill
	xor	r13, rsi
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
                                        # kill: def $eax killed $eax killed $rax def $rax
	and	eax, 15
	cmp	rax, 1
	mov	edx, 0
	mov	qword ptr [rsp + 80], rsi       # 8-byte Spill
	cmove	rdx, rsi
	cmp	rax, 2
	mov	ecx, 0
	mov	qword ptr [rsp + 72], rdi       # 8-byte Spill
	cmove	rcx, rdi
	xor	rcx, rdx
	cmp	rax, 3
	mov	edx, 0
	mov	qword ptr [rsp + 176], r8       # 8-byte Spill
	cmove	rdx, r8
	mov	qword ptr [rsp], rdx            # 8-byte Spill
	cmp	rax, 4
	mov	edx, 0
	mov	qword ptr [rsp + 168], r9       # 8-byte Spill
	cmove	rdx, r9
	cmp	rax, 5
	mov	esi, 0
	mov	qword ptr [rsp + 160], r11      # 8-byte Spill
	cmove	rsi, r11
	cmp	rax, 6
	mov	r8d, 0
	mov	qword ptr [rsp + 152], rbx      # 8-byte Spill
	cmove	r8, rbx
	cmp	rax, 7
	mov	edi, 0
	mov	qword ptr [rsp + 144], r14      # 8-byte Spill
	cmove	rdi, r14
	cmp	rax, 8
	mov	r14d, 0
	mov	qword ptr [rsp + 136], r15      # 8-byte Spill
	cmove	r14, r15
	cmp	rax, 9
	mov	r9d, 0
	mov	qword ptr [rsp + 128], r12      # 8-byte Spill
	cmove	r9, r12
	cmp	rax, 10
	mov	r15d, 0
	cmove	r15, qword ptr [rsp + 40]       # 8-byte Folded Reload
	cmp	rax, 11
	mov	ebx, 0
	mov	qword ptr [rsp + 120], rbp      # 8-byte Spill
	cmove	rbx, rbp
	cmp	rax, 12
	mov	r11d, 0
	cmove	r11, qword ptr [rsp + 56]       # 8-byte Folded Reload
	cmp	rax, 13
	mov	ebp, 0
	mov	qword ptr [rsp + 112], r10      # 8-byte Spill
	cmove	rbp, r10
	cmp	rax, 14
	mov	r12d, 0
	cmove	r12, qword ptr [rsp + 32]       # 8-byte Folded Reload
	cmp	rax, 15
	mov	eax, 0
	mov	qword ptr [rsp + 104], r13      # 8-byte Spill
	cmove	rax, r13
	xor	r14, rdx
	xor	r14, rcx
	xor	rsi, qword ptr [rsp]            # 8-byte Folded Reload
	xor	rsi, r14
	xor	r9, r8
	xor	r9, rsi
	xor	r11, r15
	xor	r11, rdi
	xor	edi, edi
	xor	r11, r9
	xor	rbp, rbx
	xor	rbp, r12
	xor	rbp, r11
	xor	rbp, rax
	mov	edx, 60
	xor	r11d, r11d
	jmp	.LBB1_3
	.p2align	4
.LBB1_2:                                #   in Loop: Header=BB1_3 Depth=1
	xor	rbp, qword ptr [rsp + 48]       # 8-byte Folded Reload
	xor	r10, r13
	xor	r10, rbp
	xor	rdi, r14
	xor	rdi, qword ptr [rsp + 64]       # 8-byte Folded Reload
	xor	rdi, r10
	xor	r9, r8
	xor	r9, rax
	xor	r9, rcx
	xor	r9, rdi
	xor	rbx, r12
	xor	rbx, r15
	xor	rbx, r11
	xor	rbx, r9
	mov	rax, rbx
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	ecx, edi
	shl	rax, cl
	mov	ecx, edx
	shr	rbx, cl
	mov	rbp, qword ptr [rsp]            # 8-byte Reload
	xor	rbp, rax
	mov	r11, qword ptr [rsp + 8]        # 8-byte Reload
	xor	r11, rbx
	add	rdx, -4
	cmp	rdi, 60
	jae	.LBB1_35
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	mov	qword ptr [rsp], rbp            # 8-byte Spill
	add	rdi, 4
	mov	rsi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	ecx, edi
	shr	rsi, cl
	and	esi, 15
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	cmp	rsi, 1
	je	.LBB1_4
# %bb.18:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	mov	rbp, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 2
	jne	.LBB1_19
.LBB1_5:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r10, qword ptr [rsp + 176]      # 8-byte Reload
	cmp	rsi, 3
	je	.LBB1_6
.LBB1_20:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r10d, r10d
	mov	qword ptr [rsp + 24], rdi       # 8-byte Spill
	mov	r13, qword ptr [rsp + 168]      # 8-byte Reload
	cmp	rsi, 4
	jne	.LBB1_21
.LBB1_7:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rdi, qword ptr [rsp + 160]      # 8-byte Reload
	cmp	rsi, 5
	je	.LBB1_8
.LBB1_22:                               #   in Loop: Header=BB1_3 Depth=1
	xor	edi, edi
	mov	r14, qword ptr [rsp + 152]      # 8-byte Reload
	cmp	rsi, 6
	jne	.LBB1_23
.LBB1_9:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rcx, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 7
	je	.LBB1_10
.LBB1_24:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ecx, ecx
	mov	r9, qword ptr [rsp + 136]       # 8-byte Reload
	cmp	rsi, 8
	jne	.LBB1_25
.LBB1_11:                               #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 48], rax       # 8-byte Spill
	mov	r8, qword ptr [rsp + 128]       # 8-byte Reload
	cmp	rsi, 9
	je	.LBB1_12
.LBB1_26:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r8d, r8d
	mov	qword ptr [rsp + 64], rcx       # 8-byte Spill
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rsi, 10
	jne	.LBB1_27
.LBB1_13:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rcx, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 11
	je	.LBB1_14
.LBB1_28:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ecx, ecx
	mov	rbx, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 12
	jne	.LBB1_29
.LBB1_15:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r12, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 13
	je	.LBB1_16
.LBB1_30:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r12d, r12d
	mov	qword ptr [rsp + 8], r11        # 8-byte Spill
	mov	r15, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rsi, 14
	jne	.LBB1_31
.LBB1_17:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r11, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_2
	jmp	.LBB1_32
	.p2align	4
.LBB1_4:                                #   in Loop: Header=BB1_3 Depth=1
	mov	rbp, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 2
	je	.LBB1_5
.LBB1_19:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebp, ebp
	mov	r10, qword ptr [rsp + 176]      # 8-byte Reload
	cmp	rsi, 3
	jne	.LBB1_20
.LBB1_6:                                #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 24], rdi       # 8-byte Spill
	mov	r13, qword ptr [rsp + 168]      # 8-byte Reload
	cmp	rsi, 4
	je	.LBB1_7
.LBB1_21:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r13d, r13d
	mov	rdi, qword ptr [rsp + 160]      # 8-byte Reload
	cmp	rsi, 5
	jne	.LBB1_22
.LBB1_8:                                #   in Loop: Header=BB1_3 Depth=1
	mov	r14, qword ptr [rsp + 152]      # 8-byte Reload
	cmp	rsi, 6
	je	.LBB1_9
.LBB1_23:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r14d, r14d
	mov	rcx, qword ptr [rsp + 144]      # 8-byte Reload
	cmp	rsi, 7
	jne	.LBB1_24
.LBB1_10:                               #   in Loop: Header=BB1_3 Depth=1
	mov	r9, qword ptr [rsp + 136]       # 8-byte Reload
	cmp	rsi, 8
	je	.LBB1_11
.LBB1_25:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r9d, r9d
	mov	qword ptr [rsp + 48], rax       # 8-byte Spill
	mov	r8, qword ptr [rsp + 128]       # 8-byte Reload
	cmp	rsi, 9
	jne	.LBB1_26
.LBB1_12:                               #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 64], rcx       # 8-byte Spill
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rsi, 10
	je	.LBB1_13
.LBB1_27:                               #   in Loop: Header=BB1_3 Depth=1
	xor	eax, eax
	mov	rcx, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 11
	jne	.LBB1_28
.LBB1_14:                               #   in Loop: Header=BB1_3 Depth=1
	mov	rbx, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 12
	je	.LBB1_15
.LBB1_29:                               #   in Loop: Header=BB1_3 Depth=1
	xor	ebx, ebx
	mov	r12, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 13
	jne	.LBB1_30
.LBB1_16:                               #   in Loop: Header=BB1_3 Depth=1
	mov	qword ptr [rsp + 8], r11        # 8-byte Spill
	mov	r15, qword ptr [rsp + 32]       # 8-byte Reload
	cmp	rsi, 14
	je	.LBB1_17
.LBB1_31:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r15d, r15d
	mov	r11, qword ptr [rsp + 104]      # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_2
.LBB1_32:                               #   in Loop: Header=BB1_3 Depth=1
	xor	r11d, r11d
	jmp	.LBB1_2
.LBB1_33:
	mov	rax, rcx
	shr	rax
	mov	qword ptr [rsp + 64], rax       # 8-byte Spill
	lea	rbp, [rcx + 1]
	mov	qword ptr [rsp + 80], rcx       # 8-byte Spill
	mov	r14, rbp
	shr	r14
	lea	rax, [r8 + 8*r14]
	mov	qword ptr [rsp + 48], rax       # 8-byte Spill
	mov	eax, ebp
	and	eax, 1022
	mov	qword ptr [rsp + 40], rax       # 8-byte Spill
	mov	eax, eax
	lea	rax, [rbx + 8*rax]
	mov	qword ptr [rsp + 24], rax       # 8-byte Spill
	mov	r12, r14
	shl	r12, 5
	add	r12, r8
	lea	rax, [rsi + 8*r14]
	mov	qword ptr [rsp + 8], rax        # 8-byte Spill
	lea	r15, [rdx + 8*r14]
	mov	rdi, rbx
	mov	qword ptr [rsp + 32], rdx       # 8-byte Spill
	mov	rcx, r14
	mov	qword ptr [rsp], r8             # 8-byte Spill
	mov	r8, r12
	mov	r13, rsi
	call	karatsuba
	mov	rdi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 8]        # 8-byte Reload
	mov	qword ptr [rsp + 72], r15       # 8-byte Spill
	mov	rdx, r15
	mov	r15, qword ptr [rsp + 64]       # 8-byte Reload
	mov	rcx, r15
	mov	qword ptr [rsp + 56], r12       # 8-byte Spill
	mov	r8, r12
	call	karatsuba
	mov	r9, r13
	mov	r13, qword ptr [rsp]            # 8-byte Reload
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	mov	rdi, rax
	cmp	rax, 48
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	mov	qword ptr [rsp + 16], r9        # 8-byte Spill
	jae	.LBB1_36
# %bb.34:
	xor	eax, eax
	mov	r12, rdi
	mov	r14, qword ptr [rsp + 32]       # 8-byte Reload
	jmp	.LBB1_41
.LBB1_35:
	mov	r10, qword ptr [rsp + 88]       # 8-byte Reload
	lea	rax, [8*r10]
	sar	rax, 63
	lea	rcx, [4*r10]
	sar	rcx, 63
	lea	rdx, [r10 + r10]
	sar	rdx, 63
	sar	r10, 63
	mov	r9, qword ptr [rsp + 16]        # 8-byte Reload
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
	mov	rax, qword ptr [rsp + 96]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r9
	jmp	.LBB1_88
.LBB1_36:
	lea	rcx, [8*r14]
	mov	rax, r13
	sub	rax, r9
	cmp	rax, 16
	setb	dl
	sub	rax, rcx
	cmp	rax, 16
	setb	al
	mov	r14, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rsi, r14
	sub	rsi, r13
	cmp	rsi, 16
	setb	sil
	or	sil, dl
	or	sil, al
	mov	rax, qword ptr [rsp + 72]       # 8-byte Reload
	sub	rax, r13
	cmp	rax, 16
	setb	al
	mov	r8, qword ptr [rsp + 48]        # 8-byte Reload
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
	je	.LBB1_38
# %bb.37:
	xor	eax, eax
	mov	r12, rdi
	jmp	.LBB1_41
.LBB1_38:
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
.LBB1_39:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_39
# %bb.40:
	cmp	r15, rax
	je	.LBB1_46
.LBB1_41:
	mov	rcx, rax
	or	rcx, 1
	test	r12b, 2
	je	.LBB1_43
# %bb.42:
	lea	edx, [8*rax]
	add	rax, qword ptr [rsp + 8]        # 8-byte Folded Reload
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rax]
	xor	rsi, qword ptr [rdi + rdx]
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	qword ptr [rdi + rdx], rsi
	mov	rax, qword ptr [r14 + 8*rax]
	xor	rax, qword ptr [r14 + rdx]
	mov	rsi, qword ptr [rsp + 48]       # 8-byte Reload
	mov	qword ptr [rsi + rdx], rax
	mov	rax, rcx
.LBB1_43:
	cmp	r15, rcx
	je	.LBB1_46
# %bb.44:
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
	mov	r10, qword ptr [rsp + 16]       # 8-byte Reload
	lea	rax, [r10 + 8*rax]
	add	rax, 8
	add	r9, r10
	add	r9, 8
	xor	r10d, r10d
	.p2align	4
.LBB1_45:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_45
.LBB1_46:
	mov	rcx, qword ptr [rsp + 8]        # 8-byte Reload
	mov	rdx, qword ptr [rsp + 48]       # 8-byte Reload
	lea	r13, [rdx + 8*rcx]
	cmp	r15, rcx
	mov	rsi, qword ptr [rsp]            # 8-byte Reload
	jae	.LBB1_48
# %bb.47:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*r15]
	mov	qword ptr [rsi + 8*r15], rax
	mov	rax, qword ptr [r14 + 8*r15]
	mov	qword ptr [rdx + 8*r15], rax
.LBB1_48:
	mov	rdi, r13
	mov	r15, qword ptr [rsp + 56]       # 8-byte Reload
	mov	r8, r15
	mov	r14, rcx
	call	karatsuba
	cmp	r12, 9
	jae	.LBB1_50
# %bb.49:
	xor	eax, eax
	mov	r9, qword ptr [rsp]             # 8-byte Reload
	mov	r10, r14
	mov	r11, qword ptr [rsp + 40]       # 8-byte Reload
	mov	r14, qword ptr [rsp + 24]       # 8-byte Reload
	jmp	.LBB1_55
.LBB1_50:
	mov	rcx, r14
	shl	rcx, 4
	lea	rax, [rbx + rcx]
	cmp	r13, rax
	setb	al
	cmp	rbx, r15
	setb	dl
	test	al, dl
	mov	r10, r14
	mov	r11, qword ptr [rsp + 40]       # 8-byte Reload
	je	.LBB1_52
# %bb.51:
	xor	eax, eax
	mov	r9, qword ptr [rsp]             # 8-byte Reload
	mov	r14, qword ptr [rsp + 24]       # 8-byte Reload
	jmp	.LBB1_55
.LBB1_52:
	mov	eax, ebp
	and	eax, 1020
	mov	r9, qword ptr [rsp]             # 8-byte Reload
	add	rcx, r9
	add	rcx, 16
	lea	rdx, [8*rbp]
	and	rdx, -32
	xor	esi, esi
	mov	r14, qword ptr [rsp + 24]       # 8-byte Reload
	.p2align	4
.LBB1_53:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_53
# %bb.54:
	cmp	r11d, eax
	je	.LBB1_61
.LBB1_55:
	mov	rdx, rbp
	mov	rcx, rax
	and	rdx, 2
	je	.LBB1_58
# %bb.56:
	mov	rcx, rax
	.p2align	4
.LBB1_57:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rbx + 8*rcx]
	xor	qword ptr [r13 + 8*rcx], rsi
	inc	rcx
	dec	rdx
	jne	.LBB1_57
.LBB1_58:
	sub	rax, r11
	cmp	rax, -4
	ja	.LBB1_61
# %bb.59:
	mov	rax, r10
	shl	rax, 4
	add	rax, r9
	add	rax, 24
	.p2align	4
.LBB1_60:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_60
.LBB1_61:
	mov	eax, r12d
	and	eax, 510
	cmp	r12, 10
	jb	.LBB1_62
# %bb.63:
	mov	rdx, qword ptr [rsp + 64]       # 8-byte Reload
	add	rdx, r10
	shl	rdx, 4
	lea	rcx, [r9 + rdx]
	add	rdx, rbx
	cmp	r13, rdx
	setb	dl
	cmp	r14, rcx
	setb	cl
	test	dl, cl
	je	.LBB1_65
.LBB1_62:
	xor	ecx, ecx
.LBB1_68:
	mov	rsi, r12
	mov	rdx, rcx
	and	rsi, 2
	je	.LBB1_71
# %bb.69:
	mov	rdx, rcx
	.p2align	4
.LBB1_70:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, qword ptr [r14 + 8*rdx]
	xor	qword ptr [r13 + 8*rdx], rdi
	inc	rdx
	dec	rsi
	jne	.LBB1_70
.LBB1_71:
	sub	rcx, rax
	cmp	rcx, -4
	ja	.LBB1_74
# %bb.72:
	mov	rsi, r10
	shl	rsi, 4
	lea	rcx, [rbx + rsi]
	add	rcx, 24
	add	rsi, r9
	add	rsi, 24
	.p2align	4
.LBB1_73:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_73
	jmp	.LBB1_74
.LBB1_65:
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
.LBB1_66:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_66
# %bb.67:
	cmp	eax, ecx
	jne	.LBB1_68
.LBB1_74:
	lea	rax, [rbx + 8*r10]
	cmp	r12, 9
	jb	.LBB1_75
# %bb.76:
	cmp	rax, r15
	jae	.LBB1_79
# %bb.77:
	lea	rcx, [r10 + 2*r10]
	lea	rcx, [rbx + 8*rcx]
	cmp	r13, rcx
	jae	.LBB1_79
.LBB1_75:
	xor	ecx, ecx
.LBB1_82:
	mov	rdx, rcx
	and	rbp, 2
	je	.LBB1_85
# %bb.83:
	mov	rdx, rcx
	.p2align	4
.LBB1_84:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [r13 + 8*rdx]
	xor	qword ptr [rax + 8*rdx], rsi
	inc	rdx
	dec	rbp
	jne	.LBB1_84
.LBB1_85:
	sub	rcx, r11
	cmp	rcx, -4
	ja	.LBB1_88
# %bb.86:
	lea	rax, [rbx + 8*r10]
	add	rax, 24
	shl	r10, 4
	lea	rcx, [r10 + r9]
	add	rcx, 24
	.p2align	4
.LBB1_87:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_87
	jmp	.LBB1_88
.LBB1_79:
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
.LBB1_80:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_80
# %bb.81:
	cmp	r11d, ecx
	jne	.LBB1_82
.LBB1_88:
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
