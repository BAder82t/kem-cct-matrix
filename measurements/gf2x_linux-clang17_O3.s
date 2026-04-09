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
	mov	qword ptr [rsp + 80], rdi       # 8-byte Spill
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
	mov	qword ptr [rsp + 96], rcx       # 8-byte Spill
	lea	rcx, [rcx + 8*rbx]
	mov	qword ptr [rsp], rcx            # 8-byte Spill
	mov	qword ptr [rsp + 72], r14       # 8-byte Spill
	and	r14, -2
	lea	rcx, [rdi + 8*r14]
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
	mov	r13, rbx
	shl	r13, 5
	add	r13, r8
	lea	rbp, [rsi + 8*rbx]
	lea	rcx, [rdx + 8*rbx]
	mov	qword ptr [rsp + 88], rcx       # 8-byte Spill
	mov	rcx, rbx
	mov	qword ptr [rsp + 24], rdx       # 8-byte Spill
	mov	r8, r13
	mov	qword ptr [rsp + 32], r9        # 8-byte Spill
	mov	qword ptr [rsp + 16], rsi       # 8-byte Spill
	call	karatsuba
	mov	rdi, qword ptr [rsp + 48]       # 8-byte Reload
	mov	qword ptr [rsp + 64], rbp       # 8-byte Spill
	mov	rsi, rbp
	mov	rbp, qword ptr [rsp + 88]       # 8-byte Reload
	mov	rdx, rbp
	mov	rcx, r15
	mov	r8, r13
	call	karatsuba
	mov	rdi, qword ptr [rsp]            # 8-byte Reload
	mov	r8, r13
	mov	rdx, qword ptr [rsp + 96]       # 8-byte Reload
	mov	rax, qword ptr [rsp + 32]       # 8-byte Reload
	mov	rsi, r12
	test	rax, rax
	je	.LBB1_1
# %bb.3:
	mov	r10, qword ptr [rsp + 64]       # 8-byte Reload
	mov	qword ptr [rsp + 40], r15       # 8-byte Spill
	mov	rcx, rbx
	mov	r15, qword ptr [rsp + 72]       # 8-byte Reload
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	cmp	rax, 100
	mov	qword ptr [rsp + 56], r8        # 8-byte Spill
	jae	.LBB1_43
# %bb.4:
	mov	rbp, rdx
	xor	eax, eax
	mov	r13, r12
	mov	rbx, qword ptr [rsp + 8]        # 8-byte Reload
	mov	r14, r15
	mov	r12, rcx
	mov	r15, rdi
.LBB1_5:
	mov	rcx, rax
	or	rcx, 1
	test	byte ptr [rsp + 32], 2          # 1-byte Folded Reload
	je	.LBB1_7
# %bb.6:
	lea	rdx, [rax + r12]
	mov	rdi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rsi, qword ptr [rdi + 8*rdx]
	xor	rsi, qword ptr [rdi + 8*rax]
	mov	qword ptr [r13 + 8*rax], rsi
	mov	rsi, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rdx, qword ptr [rsi + 8*rdx]
	xor	rdx, qword ptr [rsi + 8*rax]
	mov	qword ptr [rbp + 8*rax], rdx
	mov	rax, rcx
.LBB1_7:
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rdx, rcx
	je	.LBB1_63
# %bb.8:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	sub	rcx, rax
	lea	rdx, [8*rax + 8]
	add	rdx, r13
	mov	r9, r14
	shr	r9
	lea	rsi, [rdx + 8*r9]
	mov	r8, qword ptr [rsp + 24]        # 8-byte Reload
	lea	rdi, [r8 + 8*rax]
	add	rdi, 8
	add	r9, rax
	lea	r8, [r8 + 8*r9]
	add	r8, 8
	mov	r10, qword ptr [rsp + 16]       # 8-byte Reload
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
	jmp	.LBB1_63
.LBB1_10:
	mov	rax, qword ptr [rsi]
	mov	rcx, qword ptr [rdx]
	movabs	rsi, 1152921504606846975
	mov	qword ptr [rsp + 104], rcx      # 8-byte Spill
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
	mov	qword ptr [rsp + 24], rbp       # 8-byte Spill
	xor	rbp, rsi
	lea	r10, [4*r8]
	mov	qword ptr [rsp + 72], r10       # 8-byte Spill
	xor	r10, rsi
	lea	r13, [r14 + r14]
	mov	qword ptr [rsp + 64], r13       # 8-byte Spill
	xor	r13, rsi
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
                                        # kill: def $eax killed $eax killed $rax def $rax
	and	eax, 15
	cmp	rax, 1
	mov	edx, 0
	mov	qword ptr [rsp + 40], rsi       # 8-byte Spill
	cmove	rdx, rsi
	cmp	rax, 2
	mov	ecx, 0
	mov	qword ptr [rsp + 56], rdi       # 8-byte Spill
	cmove	rcx, rdi
	xor	rcx, rdx
	cmp	rax, 3
	mov	edx, 0
	mov	qword ptr [rsp + 8], r8         # 8-byte Spill
	cmove	rdx, r8
	mov	qword ptr [rsp + 32], rdx       # 8-byte Spill
	cmp	rax, 4
	mov	edx, 0
	mov	qword ptr [rsp + 176], r9       # 8-byte Spill
	cmove	rdx, r9
	cmp	rax, 5
	mov	esi, 0
	mov	qword ptr [rsp + 168], r11      # 8-byte Spill
	cmove	rsi, r11
	cmp	rax, 6
	mov	r8d, 0
	mov	qword ptr [rsp + 160], rbx      # 8-byte Spill
	cmove	r8, rbx
	cmp	rax, 7
	mov	edi, 0
	mov	qword ptr [rsp + 152], r14      # 8-byte Spill
	cmove	rdi, r14
	cmp	rax, 8
	mov	r14d, 0
	mov	qword ptr [rsp + 144], r15      # 8-byte Spill
	cmove	r14, r15
	cmp	rax, 9
	mov	r9d, 0
	mov	qword ptr [rsp + 136], r12      # 8-byte Spill
	cmove	r9, r12
	cmp	rax, 10
	mov	r15d, 0
	cmove	r15, qword ptr [rsp + 24]       # 8-byte Folded Reload
	cmp	rax, 11
	mov	ebx, 0
	mov	qword ptr [rsp + 128], rbp      # 8-byte Spill
	cmove	rbx, rbp
	cmp	rax, 12
	mov	r11d, 0
	cmove	r11, qword ptr [rsp + 72]       # 8-byte Folded Reload
	cmp	rax, 13
	mov	ebp, 0
	mov	qword ptr [rsp + 120], r10      # 8-byte Spill
	cmove	rbp, r10
	cmp	rax, 14
	mov	r12d, 0
	cmove	r12, qword ptr [rsp + 64]       # 8-byte Folded Reload
	cmp	rax, 15
	mov	eax, 0
	mov	qword ptr [rsp + 112], r13      # 8-byte Spill
	cmove	rax, r13
	xor	r14, rdx
	xor	r14, rcx
	xor	rsi, qword ptr [rsp + 32]       # 8-byte Folded Reload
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
	xor	r13, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	r10, rbx
	xor	r10, r13
	xor	rbp, r12
	xor	rbp, qword ptr [rsp + 88]       # 8-byte Folded Reload
	xor	rbp, r10
	xor	r9, r8
	xor	r9, rax
	xor	r9, rcx
	xor	r9, rbp
	xor	rdi, r14
	xor	rdi, r15
	xor	rdi, r11
	xor	rdi, r9
	mov	rax, rdi
	mov	r8, qword ptr [rsp + 48]        # 8-byte Reload
	mov	ecx, r8d
	shl	rax, cl
	mov	ecx, edx
	shr	rdi, cl
	mov	rbp, qword ptr [rsp + 32]       # 8-byte Reload
	xor	rbp, rax
	mov	r11, qword ptr [rsp]            # 8-byte Reload
	xor	r11, rdi
	add	rdx, -4
	cmp	r8, 60
	jae	.LBB1_42
.LBB1_12:                               # =>This Inner Loop Header: Depth=1
	add	r8, 4
	mov	rsi, qword ptr [rsp + 16]       # 8-byte Reload
	mov	ecx, r8d
	shr	rsi, cl
	and	esi, 15
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rsi, 1
	je	.LBB1_13
# %bb.27:                               #   in Loop: Header=BB1_12 Depth=1
	xor	eax, eax
	mov	r13, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 2
	jne	.LBB1_28
.LBB1_14:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r10, qword ptr [rsp + 8]        # 8-byte Reload
	cmp	rsi, 3
	je	.LBB1_15
.LBB1_29:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r10d, r10d
	mov	qword ptr [rsp + 32], rbp       # 8-byte Spill
	mov	rbx, qword ptr [rsp + 176]      # 8-byte Reload
	cmp	rsi, 4
	jne	.LBB1_30
.LBB1_16:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rbp, qword ptr [rsp + 168]      # 8-byte Reload
	cmp	rsi, 5
	je	.LBB1_17
.LBB1_31:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ebp, ebp
	mov	r12, qword ptr [rsp + 160]      # 8-byte Reload
	cmp	rsi, 6
	jne	.LBB1_32
.LBB1_18:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rcx, qword ptr [rsp + 152]      # 8-byte Reload
	cmp	rsi, 7
	je	.LBB1_19
.LBB1_33:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ecx, ecx
	mov	qword ptr [rsp + 48], r8        # 8-byte Spill
	mov	r9, qword ptr [rsp + 144]       # 8-byte Reload
	cmp	rsi, 8
	jne	.LBB1_34
.LBB1_20:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 96], rax       # 8-byte Spill
	mov	r8, qword ptr [rsp + 136]       # 8-byte Reload
	cmp	rsi, 9
	je	.LBB1_21
.LBB1_35:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r8d, r8d
	mov	qword ptr [rsp + 88], rcx       # 8-byte Spill
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	cmp	rsi, 10
	jne	.LBB1_36
.LBB1_22:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rcx, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 11
	je	.LBB1_23
.LBB1_37:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ecx, ecx
	mov	rdi, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 12
	jne	.LBB1_38
.LBB1_24:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r14, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 13
	je	.LBB1_25
.LBB1_39:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r14d, r14d
	mov	qword ptr [rsp], r11            # 8-byte Spill
	mov	r15, qword ptr [rsp + 64]       # 8-byte Reload
	cmp	rsi, 14
	jne	.LBB1_40
.LBB1_26:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r11, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_11
	jmp	.LBB1_41
	.p2align	4, 0x90
.LBB1_13:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r13, qword ptr [rsp + 56]       # 8-byte Reload
	cmp	rsi, 2
	je	.LBB1_14
.LBB1_28:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r13d, r13d
	mov	r10, qword ptr [rsp + 8]        # 8-byte Reload
	cmp	rsi, 3
	jne	.LBB1_29
.LBB1_15:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 32], rbp       # 8-byte Spill
	mov	rbx, qword ptr [rsp + 176]      # 8-byte Reload
	cmp	rsi, 4
	je	.LBB1_16
.LBB1_30:                               #   in Loop: Header=BB1_12 Depth=1
	xor	ebx, ebx
	mov	rbp, qword ptr [rsp + 168]      # 8-byte Reload
	cmp	rsi, 5
	jne	.LBB1_31
.LBB1_17:                               #   in Loop: Header=BB1_12 Depth=1
	mov	r12, qword ptr [rsp + 160]      # 8-byte Reload
	cmp	rsi, 6
	je	.LBB1_18
.LBB1_32:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r12d, r12d
	mov	rcx, qword ptr [rsp + 152]      # 8-byte Reload
	cmp	rsi, 7
	jne	.LBB1_33
.LBB1_19:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 48], r8        # 8-byte Spill
	mov	r9, qword ptr [rsp + 144]       # 8-byte Reload
	cmp	rsi, 8
	je	.LBB1_20
.LBB1_34:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r9d, r9d
	mov	qword ptr [rsp + 96], rax       # 8-byte Spill
	mov	r8, qword ptr [rsp + 136]       # 8-byte Reload
	cmp	rsi, 9
	jne	.LBB1_35
.LBB1_21:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp + 88], rcx       # 8-byte Spill
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	cmp	rsi, 10
	je	.LBB1_22
.LBB1_36:                               #   in Loop: Header=BB1_12 Depth=1
	xor	eax, eax
	mov	rcx, qword ptr [rsp + 128]      # 8-byte Reload
	cmp	rsi, 11
	jne	.LBB1_37
.LBB1_23:                               #   in Loop: Header=BB1_12 Depth=1
	mov	rdi, qword ptr [rsp + 72]       # 8-byte Reload
	cmp	rsi, 12
	je	.LBB1_24
.LBB1_38:                               #   in Loop: Header=BB1_12 Depth=1
	xor	edi, edi
	mov	r14, qword ptr [rsp + 120]      # 8-byte Reload
	cmp	rsi, 13
	jne	.LBB1_39
.LBB1_25:                               #   in Loop: Header=BB1_12 Depth=1
	mov	qword ptr [rsp], r11            # 8-byte Spill
	mov	r15, qword ptr [rsp + 64]       # 8-byte Reload
	cmp	rsi, 14
	je	.LBB1_26
.LBB1_40:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r15d, r15d
	mov	r11, qword ptr [rsp + 112]      # 8-byte Reload
	cmp	rsi, 15
	je	.LBB1_11
.LBB1_41:                               #   in Loop: Header=BB1_12 Depth=1
	xor	r11d, r11d
	jmp	.LBB1_11
.LBB1_42:
	mov	r10, qword ptr [rsp + 104]      # 8-byte Reload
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
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r9
	jmp	.LBB1_109
.LBB1_43:
	mov	r13, r12
	mov	r12, rcx
	lea	rcx, [8*rcx]
	add	rcx, r13
	mov	r14, rcx
	sub	r14, r10
	xor	eax, eax
	cmp	r14, 16
	jb	.LBB1_113
# %bb.44:
	mov	rbx, rcx
	sub	rbx, qword ptr [rsp + 16]       # 8-byte Folded Reload
	cmp	rbx, 16
	jb	.LBB1_113
# %bb.45:
	mov	rdi, rcx
	sub	rdi, rbp
	cmp	rdi, 16
	jb	.LBB1_113
# %bb.46:
	mov	r11, qword ptr [rsp + 24]       # 8-byte Reload
	sub	rcx, r11
	cmp	rcx, 16
	jb	.LBB1_113
# %bb.47:
	mov	rsi, rbp
	mov	rbp, rdx
	mov	r9, r13
	sub	r9, r10
	cmp	r9, 16
	jb	.LBB1_111
# %bb.48:
	mov	r10, r13
	sub	r10, qword ptr [rsp + 16]       # 8-byte Folded Reload
	cmp	r10, 16
	jb	.LBB1_111
# %bb.49:
	sub	rsi, r13
	cmp	rsi, 16
	jb	.LBB1_111
# %bb.50:
	sub	r11, r13
	cmp	r11, 16
	jb	.LBB1_111
# %bb.51:
	mov	rdx, rsi
	lea	rsi, [8*r12]
	cmp	rsi, 16
	jb	.LBB1_111
# %bb.52:
	cmp	r10, 16
	jb	.LBB1_111
# %bb.53:
	cmp	r9, 16
	jb	.LBB1_111
# %bb.54:
	cmp	r11, 16
	jb	.LBB1_111
# %bb.55:
	cmp	rdx, 16
	jb	.LBB1_111
# %bb.56:
	cmp	rbx, 16
	mov	rbx, qword ptr [rsp + 8]        # 8-byte Reload
	jb	.LBB1_112
# %bb.57:
	cmp	r14, 16
	jb	.LBB1_112
# %bb.58:
	cmp	rcx, 16
	mov	r14, r15
	jb	.LBB1_110
# %bb.59:
	cmp	rdi, 16
	mov	r15, qword ptr [rsp]            # 8-byte Reload
	jb	.LBB1_5
# %bb.60:
	mov	r10, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rax, r10
	and	rax, -2
	mov	r8, qword ptr [rsp + 24]        # 8-byte Reload
	lea	rcx, [r8 + rsi]
	mov	r9, qword ptr [rsp + 16]        # 8-byte Reload
	lea	rdx, [r9 + rsi]
	add	rsi, r13
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_61:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_61
# %bb.62:
	cmp	r10, rax
	jne	.LBB1_5
.LBB1_63:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rcx, r12
	jae	.LBB1_65
# %bb.64:
	mov	rax, qword ptr [rsp + 16]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r13 + 8*rcx], rax
	mov	rax, qword ptr [rsp + 24]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [rbp + 8*rcx], rax
	mov	rdi, r15
	mov	rsi, r13
	mov	rdx, rbp
	mov	rcx, r12
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	call	karatsuba
	mov	r10, qword ptr [rsp + 80]       # 8-byte Reload
	mov	r11, qword ptr [rsp + 32]       # 8-byte Reload
	jmp	.LBB1_66
.LBB1_65:
	mov	rdi, r15
	mov	rsi, r13
	mov	rdx, rbp
	mov	rcx, r12
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	call	karatsuba
	mov	r11, qword ptr [rsp + 32]       # 8-byte Reload
	test	r11, r11
	mov	r10, qword ptr [rsp + 80]       # 8-byte Reload
	je	.LBB1_109
.LBB1_66:
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	rax, 10
	jae	.LBB1_68
# %bb.67:
	xor	ecx, ecx
	mov	r9, qword ptr [rsp + 48]        # 8-byte Reload
	jmp	.LBB1_74
.LBB1_68:
	lea	rcx, [r10 + 8*rax]
	cmp	r15, rcx
	mov	r9, qword ptr [rsp + 48]        # 8-byte Reload
	jae	.LBB1_71
# %bb.69:
	mov	rcx, r12
	shl	rcx, 4
	lea	rcx, [rcx + 8*rax]
	add	rcx, r13
	cmp	rcx, r10
	jbe	.LBB1_71
# %bb.70:
	xor	ecx, ecx
	jmp	.LBB1_74
.LBB1_71:
	mov	rcx, rax
	and	rcx, -4
	lea	rdx, [8*r11 + 8]
	and	rdx, -16
	add	rdx, r13
	add	rdx, 16
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_72:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_72
# %bb.73:
	cmp	rax, rcx
	je	.LBB1_80
.LBB1_74:
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	mov	rsi, rax
	and	rsi, 3
	je	.LBB1_77
# %bb.75:
	lea	rdi, [8*r11 + 8]
	and	rdi, -16
	add	rdi, r13
	shl	rsi, 3
	.p2align	4, 0x90
.LBB1_76:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r10 + 8*rcx]
	xor	qword ptr [rdi + 8*rcx], r8
	inc	rcx
	add	rsi, -8
	jne	.LBB1_76
.LBB1_77:
	cmp	rdx, 3
	jb	.LBB1_80
# %bb.78:
	lea	rdx, [8*r11 + 8]
	and	rdx, -16
	add	rdx, r13
	add	rdx, 24
	.p2align	4, 0x90
.LBB1_79:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_79
.LBB1_80:
	test	r11, r11
	je	.LBB1_83
# %bb.81:
	mov	rax, r11
	and	rax, -2
	cmp	rax, 1
	adc	rax, 0
	cmp	rax, 10
	jb	.LBB1_82
# %bb.84:
	mov	rcx, r12
	shl	rcx, 4
	lea	rcx, [rcx + 8*rax]
	lea	rdx, [r10 + rcx]
	cmp	r15, rdx
	jae	.LBB1_87
# %bb.85:
	add	rcx, r13
	cmp	r9, rcx
	jae	.LBB1_87
.LBB1_82:
	xor	ecx, ecx
.LBB1_90:
	mov	rdx, rcx
	not	rdx
	add	rdx, rax
	mov	rsi, rax
	and	rsi, 3
	je	.LBB1_93
# %bb.91:
	lea	rdi, [8*r11 + 8]
	and	rdi, -16
	lea	r8, [r10 + rdi]
	add	rdi, r13
	.p2align	4, 0x90
.LBB1_92:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [r8 + 8*rcx]
	xor	qword ptr [rdi + 8*rcx], r9
	inc	rcx
	dec	rsi
	jne	.LBB1_92
.LBB1_93:
	cmp	rdx, 3
	jb	.LBB1_96
# %bb.94:
	lea	rsi, [8*r11 + 8]
	and	rsi, -16
	lea	rdx, [r10 + rsi]
	add	rdx, 24
	add	rsi, r13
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
.LBB1_83:
	xor	ebx, ebx
.LBB1_96:
	cmp	rbx, 1
	adc	rbx, 0
	cmp	rbx, 12
	jb	.LBB1_97
# %bb.98:
	lea	rax, [r10 + 8*r12]
	mov	rcx, r12
	shl	rcx, 4
	lea	rcx, [rcx + 8*rbx]
	add	rcx, r13
	cmp	rax, rcx
	jae	.LBB1_101
# %bb.99:
	lea	rax, [8*r12]
	lea	rax, [rax + 8*rbx]
	add	rax, r10
	cmp	r15, rax
	jae	.LBB1_101
.LBB1_97:
	xor	eax, eax
.LBB1_104:
	mov	rcx, rax
	or	rcx, 1
	test	bl, 1
	je	.LBB1_106
# %bb.105:
	add	r12, rax
	mov	rax, qword ptr [r15 + 8*rax]
	xor	qword ptr [r10 + 8*r12], rax
	mov	rax, rcx
.LBB1_106:
	cmp	rbx, rcx
	je	.LBB1_109
# %bb.107:
	shr	r14
	lea	rcx, [r10 + 8*r14]
	add	rcx, 8
	shl	r14, 4
	lea	rdx, [r14 + r13]
	add	rdx, 8
	.p2align	4, 0x90
.LBB1_108:                              # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [rdx + 8*rax - 8]
	xor	qword ptr [rcx + 8*rax - 8], rsi
	mov	rsi, qword ptr [rdx + 8*rax]
	xor	qword ptr [rcx + 8*rax], rsi
	add	rax, 2
	cmp	rbx, rax
	jne	.LBB1_108
	jmp	.LBB1_109
.LBB1_101:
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
.LBB1_102:                              # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_102
# %bb.103:
	cmp	rbx, rax
	jne	.LBB1_104
.LBB1_109:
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
.LBB1_87:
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
.LBB1_88:                               # =>This Inner Loop Header: Depth=1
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
	jne	.LBB1_88
# %bb.89:
	cmp	rax, rcx
	je	.LBB1_96
	jmp	.LBB1_90
.LBB1_110:
	mov	r15, qword ptr [rsp]            # 8-byte Reload
	jmp	.LBB1_5
.LBB1_113:
	mov	rbp, rdx
.LBB1_111:
	mov	rbx, qword ptr [rsp + 8]        # 8-byte Reload
.LBB1_112:
	mov	r14, r15
	mov	r15, qword ptr [rsp]            # 8-byte Reload
	jmp	.LBB1_5
.Lfunc_end1:
	.size	karatsuba, .Lfunc_end1-karatsuba
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 17.0.6 (++20231208085813+6009708b4367-1~exp1~20231208085906.81)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
