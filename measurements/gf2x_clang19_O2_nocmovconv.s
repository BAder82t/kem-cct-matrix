	.text
	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
.set @feat.00, 0
	.intel_syntax noprefix
	.file	"gf2x.c"
	.def	PQCLEAN_HQC128_CLEAN_vect_mul;
	.scl	2;
	.type	32;
	.endef
	.globl	PQCLEAN_HQC128_CLEAN_vect_mul   # -- Begin function PQCLEAN_HQC128_CLEAN_vect_mul
	.p2align	4, 0x90
PQCLEAN_HQC128_CLEAN_vect_mul:          # @PQCLEAN_HQC128_CLEAN_vect_mul
.seh_proc PQCLEAN_HQC128_CLEAN_vect_mul
# %bb.0:
	push	r15
	.seh_pushreg r15
	push	r14
	.seh_pushreg r14
	push	rsi
	.seh_pushreg rsi
	push	rdi
	.seh_pushreg rdi
	push	rbx
	.seh_pushreg rbx
	mov	eax, 22208
	call	___chkstk_ms
	sub	rsp, rax
	.seh_stackalloc 22208
	.seh_endprologue
	mov	rdi, r8
	mov	rbx, rdx
	mov	rsi, rcx
	lea	r14, [rsp + 4480]
	mov	r8d, 17728
	mov	rcx, r14
	xor	edx, edx
	call	memset
	lea	r15, [rsp + 48]
	mov	r8d, 4432
	mov	rcx, r15
	xor	edx, edx
	call	memset
	mov	qword ptr [rsp + 32], r14
	mov	r9d, 277
	mov	rcx, r15
	mov	rdx, rbx
	mov	r8, rdi
	call	karatsuba
	mov	eax, 2
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm0, xmmword ptr [rsp + 8*rax + 2240]
	movdqa	xmm1, xmmword ptr [rsp + 8*rax + 2256]
	psrlq	xmm0, 5
	psrlq	xmm1, 5
	movdqu	xmm2, xmmword ptr [rsp + 8*rax + 2248]
	movdqu	xmm3, xmmword ptr [rsp + 8*rax + 2264]
	psllq	xmm2, 59
	psllq	xmm3, 59
	pxor	xmm0, xmmword ptr [rsp + 8*rax + 32]
	pxor	xmm0, xmm2
	pxor	xmm1, xmmword ptr [rsp + 8*rax + 48]
	pxor	xmm1, xmm3
	movdqu	xmmword ptr [rsi + 8*rax - 16], xmm0
	movdqu	xmmword ptr [rsi + 8*rax], xmm1
	add	rax, 4
	cmp	rax, 278
	jne	.LBB0_1
# %bb.2:
	mov	eax, dword ptr [rsp + 4464]
	shr	eax, 5
	xor	eax, dword ptr [rsp + 2256]
	and	eax, 31
	mov	qword ptr [rsi + 2208], rax
	add	rsp, 22208
	pop	rbx
	pop	rdi
	pop	rsi
	pop	r14
	pop	r15
	ret
	.seh_endproc
                                        # -- End function
	.def	karatsuba;
	.scl	3;
	.type	32;
	.endef
	.p2align	4, 0x90                         # -- Begin function karatsuba
karatsuba:                              # @karatsuba
.seh_proc karatsuba
# %bb.0:
	push	r15
	.seh_pushreg r15
	push	r14
	.seh_pushreg r14
	push	r13
	.seh_pushreg r13
	push	r12
	.seh_pushreg r12
	push	rsi
	.seh_pushreg rsi
	push	rdi
	.seh_pushreg rdi
	push	rbp
	.seh_pushreg rbp
	push	rbx
	.seh_pushreg rbx
	sub	rsp, 216
	.seh_stackalloc 216
	.seh_endprologue
	mov	rdi, r9
	mov	rbx, qword ptr [rsp + 320]
	.p2align	4, 0x90
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	cmp	rdi, 1
	mov	qword ptr [rsp + 48], rcx       # 8-byte Spill
	je	.LBB1_2
# %bb.5:                                #   in Loop: Header=BB1_1 Depth=1
	mov	rbp, rbx
	mov	r14, rdi
	mov	r12, rdi
	shr	r12
	lea	rsi, [rdi + 1]
	mov	rdi, rsi
	shr	rdi
	lea	r9, [rbx + 8*rdi]
	mov	qword ptr [rsp + 56], r9        # 8-byte Spill
	lea	r9, [r9 + 8*rdi]
	mov	qword ptr [rsp + 72], r9        # 8-byte Spill
	mov	qword ptr [rsp + 104], r14      # 8-byte Spill
	mov	r13, rsi
	and	r13, -2
	lea	r9, [rcx + 8*r13]
	mov	qword ptr [rsp + 80], r9        # 8-byte Spill
	mov	rbx, rdi
	shl	rbx, 5
	add	rbx, rbp
	lea	r14, [rdx + 8*rdi]
	lea	r15, [r8 + 8*rdi]
	mov	qword ptr [rsp + 32], rbx
	mov	r9, rdi
	mov	qword ptr [rsp + 96], r8        # 8-byte Spill
	mov	qword ptr [rsp + 64], rdx       # 8-byte Spill
	call	karatsuba
	mov	qword ptr [rsp + 32], rbx
	mov	rcx, qword ptr [rsp + 80]       # 8-byte Reload
	mov	rdx, r14
	mov	r8, r15
	mov	r9, r12
	call	karatsuba
	mov	rax, qword ptr [rsp + 104]      # 8-byte Reload
	mov	rcx, qword ptr [rsp + 72]       # 8-byte Reload
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	mov	rdx, rbp
	test	rax, rax
	je	.LBB1_1
# %bb.6:
	mov	qword ptr [rsp + 40], r12       # 8-byte Spill
	mov	r10, qword ptr [rsp + 96]       # 8-byte Reload
	mov	rcx, rdi
	mov	rdi, rsi
	mov	qword ptr [rsp + 88], r13       # 8-byte Spill
	cmp	rax, 51
	mov	rsi, rax
	ja	.LBB1_14
# %bb.7:
	xor	eax, eax
	mov	r12, rbp
	mov	r13, rcx
	mov	rbp, r10
	jmp	.LBB1_8
.LBB1_2:
	mov	rcx, qword ptr [rdx]
	mov	rax, qword ptr [r8]
	movabs	r10, 1152921504606846975
	mov	qword ptr [rsp + 200], rax      # 8-byte Spill
	and	r10, rax
	lea	r9, [r10 + r10]
	mov	rsi, r9
	xor	rsi, r10
	lea	r15, [4*r10]
	mov	rdi, r15
	xor	rdi, r10
	lea	rbx, [rsi + rsi]
	mov	r13, rbx
	xor	r13, r10
	lea	r14, [8*r10]
	mov	qword ptr [rsp + 72], r14       # 8-byte Spill
	xor	r14, r10
	lea	r11, [rdi + rdi]
	mov	qword ptr [rsp + 176], r11      # 8-byte Spill
	xor	r11, r10
	lea	r12, [4*rsi]
	mov	qword ptr [rsp + 184], r12      # 8-byte Spill
	xor	r12, r10
	lea	rbp, [2*r13]
	mov	qword ptr [rsp + 192], rbp      # 8-byte Spill
	xor	rbp, r10
	mov	qword ptr [rsp + 56], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	r8d, 0
	cmove	r8, r10
	cmp	rcx, 2
	mov	edx, 0
	mov	qword ptr [rsp + 80], r9        # 8-byte Spill
	cmove	rdx, r9
	xor	rdx, r8
	mov	qword ptr [rsp + 168], rdx      # 8-byte Spill
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 104], rsi      # 8-byte Spill
	cmove	rdx, rsi
	mov	qword ptr [rsp + 160], rdx      # 8-byte Spill
	cmp	rcx, 4
	mov	edx, 0
	mov	qword ptr [rsp + 64], r15       # 8-byte Spill
	cmove	rdx, r15
	mov	qword ptr [rsp + 136], rdx      # 8-byte Spill
	cmp	rcx, 5
	mov	edx, 0
	mov	qword ptr [rsp + 96], rdi       # 8-byte Spill
	cmove	rdx, rdi
	mov	qword ptr [rsp + 144], rdx      # 8-byte Spill
	cmp	rcx, 6
	mov	edx, 0
	mov	qword ptr [rsp + 40], rbx       # 8-byte Spill
	cmove	rdx, rbx
	mov	qword ptr [rsp + 152], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 88], r13       # 8-byte Spill
	cmove	rdx, r13
	mov	qword ptr [rsp + 128], rdx      # 8-byte Spill
	cmp	rcx, 8
	mov	edi, 0
	cmove	rdi, qword ptr [rsp + 72]       # 8-byte Folded Reload
	cmp	rcx, 9
	mov	edx, 0
	mov	qword ptr [rsp + 208], r14      # 8-byte Spill
	cmove	rdx, r14
	mov	qword ptr [rsp + 112], rdx      # 8-byte Spill
	cmp	rcx, 10
	mov	r9d, 0
	mov	rdx, qword ptr [rsp + 176]      # 8-byte Reload
	mov	r15, rdx
	cmove	r9, rdx
	mov	qword ptr [rsp + 120], r9       # 8-byte Spill
	cmp	rcx, 11
	mov	r13d, 0
	mov	rsi, r11
	cmove	r13, r11
	cmp	rcx, 12
	mov	edx, 0
	mov	r9, qword ptr [rsp + 184]       # 8-byte Reload
	mov	rbx, r9
	cmove	rdx, r9
	cmp	rcx, 13
	mov	r14d, 0
	mov	r11, r12
	cmove	r14, r12
	cmp	rcx, 14
	mov	r8d, 0
	mov	r9, qword ptr [rsp + 192]       # 8-byte Reload
	mov	r12, r9
	cmove	r8, r9
	cmp	rcx, 15
	mov	ecx, 0
	cmove	rcx, rbp
	xor	rdi, qword ptr [rsp + 136]      # 8-byte Folded Reload
	xor	rdi, qword ptr [rsp + 168]      # 8-byte Folded Reload
	mov	r9, qword ptr [rsp + 144]       # 8-byte Reload
	xor	r9, qword ptr [rsp + 160]       # 8-byte Folded Reload
	xor	r9, rdi
	mov	rdi, qword ptr [rsp + 112]      # 8-byte Reload
	xor	rdi, qword ptr [rsp + 152]      # 8-byte Folded Reload
	xor	rdi, r9
	xor	rdx, qword ptr [rsp + 120]      # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 128]      # 8-byte Folded Reload
	xor	rdx, rdi
	xor	r14, r13
	xor	r14, r8
	xor	r14, rdx
	xor	r14, rcx
	mov	edx, 60
	xor	edi, edi
	.p2align	4, 0x90
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	mov	ecx, eax
	shr	r8, cl
	and	r8d, 15
	cmp	r8, 1
	mov	ecx, 0
	cmove	rcx, r10
	cmp	r8, 2
	mov	r13d, 0
	cmove	r13, qword ptr [rsp + 80]       # 8-byte Folded Reload
	xor	r13, rcx
	cmp	r8, 3
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 104]      # 8-byte Folded Reload
	cmp	r8, 4
	mov	r9d, 0
	cmove	r9, qword ptr [rsp + 64]        # 8-byte Folded Reload
	xor	r9, rcx
	xor	r9, r13
	cmp	r8, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 96]       # 8-byte Folded Reload
	cmp	r8, 6
	mov	r13d, 0
	cmove	r13, qword ptr [rsp + 40]       # 8-byte Folded Reload
	xor	r13, rcx
	cmp	r8, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 88]       # 8-byte Folded Reload
	xor	rcx, r13
	xor	rcx, r9
	mov	r9d, 0
	cmp	r8, 8
	cmove	r9, qword ptr [rsp + 72]        # 8-byte Folded Reload
	mov	r13d, 0
	cmp	r8, 9
	cmove	r13, qword ptr [rsp + 208]      # 8-byte Folded Reload
	xor	r13, r9
	cmp	r8, 10
	mov	r9d, 0
	cmove	r9, r15
	xor	r9, r13
	cmp	r8, 11
	mov	r13d, 0
	cmove	r13, rsi
	xor	r13, r9
	xor	r13, rcx
	mov	ecx, 0
	cmp	r8, 12
	cmove	rcx, rbx
	mov	r9d, 0
	cmp	r8, 13
	cmove	r9, r11
	xor	r9, rcx
	cmp	r8, 14
	mov	ecx, 0
	cmove	rcx, r12
	xor	rcx, r9
	cmp	r8, 15
	mov	r8d, 0
	cmove	r8, rbp
	xor	r8, rcx
	xor	r8, r13
	mov	r9, r8
	mov	ecx, eax
	shl	r9, cl
	mov	ecx, edx
	shr	r8, cl
	xor	r14, r9
	xor	rdi, r8
	add	rdx, -4
	cmp	rax, 60
	jb	.LBB1_3
# %bb.4:
	mov	r11, qword ptr [rsp + 200]      # 8-byte Reload
	lea	rax, [8*r11]
	sar	rax, 63
	lea	rcx, [4*r11]
	sar	rcx, 63
	lea	rdx, [r11 + r11]
	sar	rdx, 63
	sar	r11, 63
	mov	rsi, qword ptr [rsp + 56]       # 8-byte Reload
	mov	r8, rsi
	shl	r8, 60
	and	r8, rax
	mov	r9, rsi
	shr	r9, 4
	and	r9, rax
	mov	r10, rsi
	shl	r10, 61
	and	r10, rcx
	mov	rax, rsi
	shr	rax, 3
	and	rax, rcx
	mov	rcx, rsi
	shl	rcx, 62
	and	rcx, rdx
	xor	rcx, r8
	mov	r8, rsi
	shr	r8, 2
	and	r8, rdx
	xor	r8, r9
	mov	rdx, rsi
	shl	rdx, 63
	and	rdx, r11
	xor	rdx, r10
	xor	rdx, rcx
	xor	rdx, r14
	shr	rsi
	and	rsi, r11
	xor	rsi, rax
	xor	rsi, r8
	xor	rsi, rdi
	mov	rax, qword ptr [rsp + 48]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], rsi
	jmp	.LBB1_63
.LBB1_14:
	mov	r12, rbp
	mov	rax, rbp
	mov	r11, qword ptr [rsp + 64]       # 8-byte Reload
	sub	rax, r11
	cmp	rax, 16
	setb	al
	mov	r13, rcx
	lea	rcx, [8*rcx]
	lea	rdx, [8*r13]
	add	rdx, rbp
	mov	r8, rdx
	sub	r8, r11
	cmp	r8, 16
	setb	r8b
	mov	r9, rbp
	mov	rbp, r10
	sub	r9, r10
	cmp	r9, 16
	setb	r9b
	or	r9b, al
	or	r9b, r8b
	sub	rdx, r10
	cmp	rdx, 16
	setb	al
	mov	rdx, r12
	sub	rdx, r14
	cmp	rdx, 16
	setb	dl
	or	dl, al
	or	dl, r9b
	sub	r15, r12
	cmp	r15, 16
	setb	al
	mov	r8, r10
	sub	r8, r12
	cmp	r8, 16
	setb	r8b
	or	r8b, al
	cmp	rcx, 16
	setb	al
	or	al, r8b
	or	al, dl
	test	al, 1
	je	.LBB1_16
# %bb.15:
	xor	eax, eax
.LBB1_8:
	mov	r14, rsi
.LBB1_9:
	mov	rcx, rax
	or	rcx, 1
	test	r14b, 2
	je	.LBB1_11
# %bb.10:
	lea	rdx, [rax + r13]
	mov	r9, qword ptr [rsp + 64]        # 8-byte Reload
	mov	r8, qword ptr [r9 + 8*rdx]
	xor	r8, qword ptr [r9 + 8*rax]
	mov	qword ptr [r12 + 8*rax], r8
	mov	rdx, qword ptr [rbp + 8*rdx]
	xor	rdx, qword ptr [rbp + 8*rax]
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	mov	qword ptr [r8 + 8*rax], rdx
	mov	rax, rcx
.LBB1_11:
	mov	rdx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rdx, rcx
	je	.LBB1_19
# %bb.12:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	sub	rcx, rax
	lea	rdx, [r12 + 8*rax]
	add	rdx, 8
	mov	r11, rdi
	shr	r11
	lea	r8, [rdx + 8*r11]
	lea	r9, [8*rax + 8]
	add	r9, rbp
	add	r11, rax
	lea	r10, [8*r11 + 8]
	add	r10, rbp
	mov	rsi, qword ptr [rsp + 64]       # 8-byte Reload
	lea	r11, [rsi + 8*r11]
	add	r11, 8
	lea	rax, [rsi + 8*rax]
	add	rax, 8
	xor	esi, esi
	.p2align	4, 0x90
.LBB1_13:                               # =>This Inner Loop Header: Depth=1
	mov	r15, qword ptr [r11 + 8*rsi - 8]
	xor	r15, qword ptr [rax + 8*rsi - 8]
	mov	qword ptr [rdx + 8*rsi - 8], r15
	mov	r15, qword ptr [r10 + 8*rsi - 8]
	xor	r15, qword ptr [r9 + 8*rsi - 8]
	mov	qword ptr [r8 + 8*rsi - 8], r15
	mov	r15, qword ptr [r11 + 8*rsi]
	xor	r15, qword ptr [rax + 8*rsi]
	mov	qword ptr [rdx + 8*rsi], r15
	mov	r15, qword ptr [r10 + 8*rsi]
	xor	r15, qword ptr [r9 + 8*rsi]
	mov	qword ptr [r8 + 8*rsi], r15
	add	rsi, 2
	cmp	rcx, rsi
	jne	.LBB1_13
	jmp	.LBB1_19
.LBB1_16:
	mov	r10, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rax, r10
	and	rax, -2
	lea	rdx, [rcx + rbp]
	lea	r8, [r11 + rcx]
	add	rcx, r12
	xor	r9d, r9d
	mov	r14, rsi
	.p2align	4, 0x90
.LBB1_17:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r11 + 8*r9]
	movups	xmm1, xmmword ptr [r8 + 8*r9]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r12 + 8*r9], xmm1
	movups	xmm0, xmmword ptr [rbp + 8*r9]
	movups	xmm1, xmmword ptr [rdx + 8*r9]
	xorps	xmm1, xmm0
	movups	xmmword ptr [rcx + 8*r9], xmm1
	add	r9, 2
	cmp	rax, r9
	jne	.LBB1_17
# %bb.18:
	cmp	r10, rax
	jne	.LBB1_9
.LBB1_19:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	cmp	rcx, r13
	jae	.LBB1_21
# %bb.20:
	mov	rax, qword ptr [rsp + 64]       # 8-byte Reload
	mov	rax, qword ptr [rax + 8*rcx]
	mov	qword ptr [r12 + 8*rcx], rax
	mov	rax, qword ptr [rbp + 8*rcx]
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	mov	qword ptr [r8 + 8*rcx], rax
	mov	qword ptr [rsp + 32], rbx
	mov	r15, qword ptr [rsp + 72]       # 8-byte Reload
	mov	rcx, r15
	mov	rdx, r12
	mov	r9, r13
	call	karatsuba
	mov	rbx, qword ptr [rsp + 88]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 80]       # 8-byte Reload
	jmp	.LBB1_22
.LBB1_21:
	mov	qword ptr [rsp + 32], rbx
	mov	r15, qword ptr [rsp + 72]       # 8-byte Reload
	mov	rcx, r15
	mov	rdx, r12
	mov	r8, qword ptr [rsp + 56]        # 8-byte Reload
	mov	r9, r13
	call	karatsuba
	test	r14, r14
	mov	rbx, qword ptr [rsp + 88]       # 8-byte Reload
	mov	rsi, qword ptr [rsp + 80]       # 8-byte Reload
	je	.LBB1_63
.LBB1_22:
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	r14, 8
	ja	.LBB1_30
# %bb.23:
	xor	ecx, ecx
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	jmp	.LBB1_24
.LBB1_30:
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	lea	rcx, [r11 + 8*rax]
	cmp	r15, rcx
	jae	.LBB1_33
# %bb.31:
	mov	rcx, r13
	shl	rcx, 4
	add	rcx, r12
	lea	rcx, [rcx + 8*rax]
	cmp	rcx, r11
	jbe	.LBB1_33
# %bb.32:
	xor	ecx, ecx
	jmp	.LBB1_24
.LBB1_33:
	mov	rcx, rax
	and	rcx, -4
	lea	rdx, [8*r14 + 8]
	and	rdx, -16
	add	rdx, r12
	add	rdx, 16
	xor	r8d, r8d
	.p2align	4, 0x90
.LBB1_34:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + 8*r8 - 16]
	movups	xmm1, xmmword ptr [rdx + 8*r8]
	movups	xmm2, xmmword ptr [r11 + 8*r8]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r11 + 8*r8 + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + 8*r8 - 16], xmm2
	movups	xmmword ptr [rdx + 8*r8], xmm0
	add	r8, 4
	cmp	rcx, r8
	jne	.LBB1_34
# %bb.35:
	cmp	rbx, rcx
	je	.LBB1_36
.LBB1_24:
	mov	r8, rax
	mov	rdx, rcx
	and	r8, 3
	je	.LBB1_27
# %bb.25:
	lea	r9, [8*r14 + 8]
	and	r9, -16
	add	r9, r12
	shl	r8d, 3
	mov	rdx, rcx
	.p2align	4, 0x90
.LBB1_26:                               # =>This Inner Loop Header: Depth=1
	mov	r10, qword ptr [r11 + 8*rdx]
	xor	qword ptr [r9 + 8*rdx], r10
	inc	rdx
	add	r8, -8
	jne	.LBB1_26
.LBB1_27:
	sub	rcx, rax
	cmp	rcx, -4
	ja	.LBB1_36
# %bb.28:
	mov	rax, rdi
	and	rax, -2
	lea	rcx, [r12 + 8*rax]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_29:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r11 + 8*rdx]
	xor	qword ptr [rcx + 8*rdx - 24], r8
	mov	r8, qword ptr [r11 + 8*rdx + 8]
	xor	qword ptr [rcx + 8*rdx - 16], r8
	mov	r8, qword ptr [r11 + 8*rdx + 16]
	xor	qword ptr [rcx + 8*rdx - 8], r8
	mov	r8, qword ptr [r11 + 8*rdx + 24]
	xor	qword ptr [rcx + 8*rdx], r8
	add	rdx, 4
	cmp	rax, rdx
	jne	.LBB1_29
.LBB1_36:
	test	r14, r14
	je	.LBB1_37
# %bb.38:
	mov	rax, r14
	and	rax, -2
	cmp	rax, 1
	mov	rcx, rax
	adc	rcx, 0
	cmp	r14, 9
	jbe	.LBB1_39
# %bb.45:
	mov	rdx, r13
	shl	rdx, 4
	lea	rdx, [rdx + 8*rcx]
	lea	r8, [r11 + rdx]
	cmp	r15, r8
	jae	.LBB1_47
# %bb.46:
	add	rdx, r12
	cmp	rsi, rdx
	jae	.LBB1_47
.LBB1_39:
	xor	edx, edx
.LBB1_40:
	mov	r9, rcx
	mov	r8, rdx
	and	r9, 3
	je	.LBB1_43
# %bb.41:
	lea	r10, [8*r14 + 8]
	and	r10, -16
	mov	r8, qword ptr [rsp + 48]        # 8-byte Reload
	lea	r11, [r8 + r10]
	add	r10, r12
	mov	r8, rdx
	.p2align	4, 0x90
.LBB1_42:                               # =>This Inner Loop Header: Depth=1
	mov	rsi, qword ptr [r11 + 8*r8]
	xor	qword ptr [r10 + 8*r8], rsi
	inc	r8
	dec	r9
	jne	.LBB1_42
.LBB1_43:
	sub	rdx, rcx
	cmp	rdx, -4
	jbe	.LBB1_64
# %bb.44:
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	jmp	.LBB1_50
.LBB1_37:
	xor	ebx, ebx
	jmp	.LBB1_50
.LBB1_64:
	lea	rdx, [8*r14 + 8]
	and	rdx, -16
	mov	r11, qword ptr [rsp + 48]       # 8-byte Reload
	lea	rcx, [r11 + rdx]
	add	rcx, 24
	add	rdx, r12
	add	rdx, 24
	.p2align	4, 0x90
.LBB1_65:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [rcx + 8*r8 - 24]
	xor	qword ptr [rdx + 8*r8 - 24], r9
	mov	r9, qword ptr [rcx + 8*r8 - 16]
	xor	qword ptr [rdx + 8*r8 - 16], r9
	mov	r9, qword ptr [rcx + 8*r8 - 8]
	xor	qword ptr [rdx + 8*r8 - 8], r9
	mov	r9, qword ptr [rcx + 8*r8]
	xor	qword ptr [rdx + 8*r8], r9
	add	r8, 4
	cmp	rax, r8
	jne	.LBB1_65
	jmp	.LBB1_50
.LBB1_47:
	mov	rdx, rcx
	and	rdx, -4
	lea	r9, [8*r14 + 8]
	and	r9, -16
	lea	r8, [r12 + r9]
	add	r8, 16
	add	r9, r11
	add	r9, 16
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_48:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r8 + 8*r10 - 16]
	movups	xmm1, xmmword ptr [r8 + 8*r10]
	movups	xmm2, xmmword ptr [r9 + 8*r10 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 8*r10]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r8 + 8*r10 - 16], xmm2
	movups	xmmword ptr [r8 + 8*r10], xmm0
	add	r10, 4
	cmp	rdx, r10
	jne	.LBB1_48
# %bb.49:
	cmp	rax, rdx
	jne	.LBB1_40
.LBB1_50:
	lea	rcx, [r11 + 8*r13]
	cmp	rbx, 1
	mov	rax, rbx
	adc	rax, 0
	cmp	rbx, 13
	jbe	.LBB1_51
# %bb.58:
	mov	rdx, r13
	shl	rdx, 4
	add	rdx, r12
	lea	rdx, [rdx + 8*rax]
	cmp	rcx, rdx
	jae	.LBB1_60
# %bb.59:
	add	r13, rax
	lea	rdx, [r11 + 8*r13]
	cmp	r15, rdx
	jae	.LBB1_60
.LBB1_51:
	xor	edx, edx
.LBB1_52:
	mov	r9, rax
	mov	r8, rdx
	and	r9, 3
	je	.LBB1_55
# %bb.53:
	lea	r10, [8*r14 + 8]
	and	r10, -16
	add	r10, r12
	mov	r8, rdx
	.p2align	4, 0x90
.LBB1_54:                               # =>This Inner Loop Header: Depth=1
	mov	r11, qword ptr [r10 + 8*r8]
	xor	qword ptr [rcx + 8*r8], r11
	inc	r8
	dec	r9
	jne	.LBB1_54
.LBB1_55:
	sub	rdx, rax
	cmp	rdx, -4
	ja	.LBB1_63
# %bb.56:
	shr	rdi
	mov	rax, qword ptr [rsp + 48]       # 8-byte Reload
	lea	rax, [rax + 8*rdi]
	add	rax, 24
	shl	rdi, 4
	lea	rcx, [r12 + rdi]
	add	rcx, 24
	.p2align	4, 0x90
.LBB1_57:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [rcx + 8*r8 - 24]
	xor	qword ptr [rax + 8*r8 - 24], rdx
	mov	rdx, qword ptr [rcx + 8*r8 - 16]
	xor	qword ptr [rax + 8*r8 - 16], rdx
	mov	rdx, qword ptr [rcx + 8*r8 - 8]
	xor	qword ptr [rax + 8*r8 - 8], rdx
	mov	rdx, qword ptr [rcx + 8*r8]
	xor	qword ptr [rax + 8*r8], rdx
	add	r8, 4
	cmp	rbx, r8
	jne	.LBB1_57
	jmp	.LBB1_63
.LBB1_60:
	mov	rdx, rax
	and	rdx, -4
	mov	r9, rdi
	shr	r9
	lea	r8, [r11 + 8*r9]
	add	r8, 16
	shl	r9, 4
	add	r9, r12
	add	r9, 16
	xor	r10d, r10d
	.p2align	4, 0x90
.LBB1_61:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r8 + 8*r10 - 16]
	movups	xmm1, xmmword ptr [r8 + 8*r10]
	movups	xmm2, xmmword ptr [r9 + 8*r10 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 8*r10]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r8 + 8*r10 - 16], xmm2
	movups	xmmword ptr [r8 + 8*r10], xmm0
	add	r10, 4
	cmp	rdx, r10
	jne	.LBB1_61
# %bb.62:
	cmp	rbx, rdx
	jne	.LBB1_52
.LBB1_63:
	add	rsp, 216
	pop	rbx
	pop	rbp
	pop	rdi
	pop	rsi
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	ret
	.seh_endproc
                                        # -- End function
	.addrsig
