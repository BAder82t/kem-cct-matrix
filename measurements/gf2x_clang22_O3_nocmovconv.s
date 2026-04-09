	.def	@feat.00;
	.scl	3;
	.type	0;
	.endef
	.globl	@feat.00
@feat.00 = 0
	.intel_syntax noprefix
	.file	"gf2x.c"
	.def	PQCLEAN_HQC128_CLEAN_vect_mul;
	.scl	2;
	.type	32;
	.endef
	.text
	.globl	PQCLEAN_HQC128_CLEAN_vect_mul   # -- Begin function PQCLEAN_HQC128_CLEAN_vect_mul
	.p2align	4
PQCLEAN_HQC128_CLEAN_vect_mul:          # @PQCLEAN_HQC128_CLEAN_vect_mul
.seh_proc PQCLEAN_HQC128_CLEAN_vect_mul
# %bb.0:
	push	r15
	.seh_pushreg r15
	push	r14
	.seh_pushreg r14
	push	r12
	.seh_pushreg r12
	push	rsi
	.seh_pushreg rsi
	push	rdi
	.seh_pushreg rdi
	push	rbx
	.seh_pushreg rbx
	mov	eax, 22216
	call	__chkstk
	sub	rsp, rax
	.seh_stackalloc 22216
	.seh_endprologue
	mov	rdi, r8
	mov	rbx, rdx
	mov	rsi, rcx
	xor	r12d, r12d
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
	.p2align	4
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm0, xmmword ptr [rsp + 8*r12 + 2256]
	movdqa	xmm1, xmmword ptr [rsp + 8*r12 + 2272]
	psrlq	xmm0, 5
	psrlq	xmm1, 5
	movdqu	xmm2, xmmword ptr [rsp + 8*r12 + 2264]
	movdqu	xmm3, xmmword ptr [rsp + 8*r12 + 2280]
	psllq	xmm2, 59
	psllq	xmm3, 59
	pxor	xmm0, xmmword ptr [rsp + 8*r12 + 48]
	pxor	xmm0, xmm2
	pxor	xmm1, xmmword ptr [rsp + 8*r12 + 64]
	pxor	xmm1, xmm3
	movdqu	xmmword ptr [rsi + 8*r12], xmm0
	movdqu	xmmword ptr [rsi + 8*r12 + 16], xmm1
	add	r12, 4
	cmp	r12, 276
	jne	.LBB0_1
# %bb.2:
	mov	eax, dword ptr [rsp + 4464]
	shr	eax, 5
	xor	eax, dword ptr [rsp + 2256]
	and	eax, 31
	mov	qword ptr [rsi + 2208], rax
	.seh_startepilogue
	add	rsp, 22216
	pop	rbx
	pop	rdi
	pop	rsi
	pop	r12
	pop	r14
	pop	r15
	.seh_endepilogue
	ret
	.seh_endproc
                                        # -- End function
	.def	karatsuba;
	.scl	3;
	.type	32;
	.endef
	.p2align	4                               # -- Begin function karatsuba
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
	sub	rsp, 168
	.seh_stackalloc 168
	.seh_endprologue
	mov	rbp, r8
	mov	rdi, rdx
	cmp	r9, 1
	mov	qword ptr [rsp + 80], rcx       # 8-byte Spill
	jne	.LBB1_4
# %bb.1:
	mov	rax, qword ptr [rbp]
	mov	rcx, qword ptr [rdi]
	movabs	r8, 1152921504606846975
	mov	qword ptr [rsp + 144], rax      # 8-byte Spill
	and	r8, rax
	lea	r11, [r8 + r8]
	mov	rdi, r11
	xor	rdi, r8
	lea	r9, [4*r8]
	mov	qword ptr [rsp + 120], r9       # 8-byte Spill
	xor	r9, r8
	lea	rbp, [rdi + rdi]
	mov	qword ptr [rsp + 128], rbp      # 8-byte Spill
	xor	rbp, r8
	lea	rbx, [8*r8]
	mov	qword ptr [rsp + 136], rbx      # 8-byte Spill
	xor	rbx, r8
	lea	rsi, [r9 + r9]
	mov	r15, rsi
	xor	r15, r8
	lea	r13, [4*rdi]
	mov	r14, r13
	xor	r14, r8
	lea	r12, [2*rbp]
	mov	r10, r12
	xor	r10, r8
	mov	qword ptr [rsp + 40], rcx       # 8-byte Spill
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
	and	ecx, 15
	xor	eax, eax
	cmp	rcx, 1
	mov	edx, 0
	mov	qword ptr [rsp + 160], r8       # 8-byte Spill
	cmove	rdx, r8
	cmp	rcx, 2
	mov	r8d, 0
	cmove	r8, r11
	xor	r8, rdx
	cmp	rcx, 3
	mov	edx, 0
	mov	qword ptr [rsp + 48], rdi       # 8-byte Spill
	cmove	rdx, rdi
	xor	rdx, r8
	cmp	rcx, 4
	mov	r11d, 0
	cmove	r11, qword ptr [rsp + 120]      # 8-byte Folded Reload
	cmp	rcx, 5
	mov	r8d, 0
	mov	qword ptr [rsp + 72], r9        # 8-byte Spill
	cmove	r8, r9
	xor	r8, r11
	xor	r8, rdx
	cmp	rcx, 6
	mov	edx, 0
	cmove	rdx, qword ptr [rsp + 128]      # 8-byte Folded Reload
	mov	qword ptr [rsp + 104], rdx      # 8-byte Spill
	cmp	rcx, 7
	mov	edx, 0
	mov	qword ptr [rsp + 64], rbp       # 8-byte Spill
	cmove	rdx, rbp
	mov	qword ptr [rsp + 112], rdx      # 8-byte Spill
	cmp	rcx, 8
	mov	edx, 0
	cmove	rdx, qword ptr [rsp + 136]      # 8-byte Folded Reload
	mov	qword ptr [rsp + 96], rdx       # 8-byte Spill
	cmp	rcx, 9
	mov	edx, 0
	mov	qword ptr [rsp + 56], rbx       # 8-byte Spill
	cmove	rdx, rbx
	cmp	rcx, 10
	mov	ebx, 0
	mov	qword ptr [rsp + 88], rsi       # 8-byte Spill
	cmove	rbx, rsi
	cmp	rcx, 11
	mov	esi, 0
	mov	qword ptr [rsp + 152], r15      # 8-byte Spill
	cmove	rsi, r15
	cmp	rcx, 12
	mov	ebp, 0
	mov	rdi, r13
	cmove	rbp, r13
	cmp	rcx, 13
	mov	r15d, 0
	mov	r13, r14
	cmove	r15, r14
	cmp	rcx, 14
	mov	r11d, 0
	cmove	r11, r12
	cmp	rcx, 15
	mov	ecx, 0
	cmove	rcx, r10
	xor	rdx, qword ptr [rsp + 96]       # 8-byte Folded Reload
	xor	rdx, qword ptr [rsp + 104]      # 8-byte Folded Reload
	xor	rdx, r8
	xor	rbp, rbx
	xor	rbp, qword ptr [rsp + 112]      # 8-byte Folded Reload
	xor	rbp, rdx
	xor	r15, rsi
	xor	r15, r11
	xor	r15, rbp
	xor	r15, rcx
	mov	edx, 60
	xor	r11d, r11d
	mov	rsi, qword ptr [rsp + 160]      # 8-byte Reload
	mov	rbx, qword ptr [rsp + 48]       # 8-byte Reload
	.p2align	4
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	add	rax, 4
	mov	r8, qword ptr [rsp + 40]        # 8-byte Reload
	mov	ecx, eax
	shr	r8, cl
	and	r8d, 15
	cmp	r8, 1
	mov	ecx, 0
	cmove	rcx, rsi
	cmp	r8, 2
	mov	ebp, 0
	lea	r14, [rsi + rsi]
	cmove	rbp, r14
	xor	rbp, rcx
	cmp	r8, 3
	mov	ecx, 0
	cmove	rcx, rbx
	cmp	r8, 4
	mov	r14d, 0
	lea	r9, [4*rsi]
	cmove	r14, r9
	xor	r14, rcx
	xor	r14, rbp
	cmp	r8, 5
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 72]       # 8-byte Folded Reload
	cmp	r8, 6
	mov	ebp, 0
	lea	r9, [rbx + rbx]
	cmove	rbp, r9
	xor	rbp, rcx
	cmp	r8, 7
	mov	ecx, 0
	cmove	rcx, qword ptr [rsp + 64]       # 8-byte Folded Reload
	xor	rcx, rbp
	xor	rcx, r14
	mov	r14d, 0
	cmp	r8, 8
	lea	r9, [8*rsi]
	cmove	r14, r9
	mov	ebp, 0
	cmp	r8, 9
	cmove	rbp, qword ptr [rsp + 56]       # 8-byte Folded Reload
	xor	rbp, r14
	cmp	r8, 10
	mov	r14d, 0
	cmove	r14, qword ptr [rsp + 88]       # 8-byte Folded Reload
	xor	r14, rbp
	cmp	r8, 11
	mov	ebp, 0
	cmove	rbp, qword ptr [rsp + 152]      # 8-byte Folded Reload
	xor	rbp, r14
	xor	rbp, rcx
	mov	ecx, 0
	cmp	r8, 12
	cmove	rcx, rdi
	mov	r14d, 0
	cmp	r8, 13
	cmove	r14, r13
	xor	r14, rcx
	cmp	r8, 14
	mov	ecx, 0
	cmove	rcx, r12
	xor	rcx, r14
	cmp	r8, 15
	mov	r8d, 0
	cmove	r8, r10
	xor	r8, rcx
	xor	r8, rbp
	mov	r14, r8
	mov	ecx, eax
	shl	r14, cl
	mov	ecx, edx
	shr	r8, cl
	xor	r15, r14
	xor	r11, r8
	add	rdx, -4
	cmp	rax, 60
	jb	.LBB1_2
# %bb.3:
	mov	rdi, qword ptr [rsp + 144]      # 8-byte Reload
	lea	rax, [8*rdi]
	sar	rax, 63
	lea	rcx, [4*rdi]
	sar	rcx, 63
	lea	rdx, [rdi + rdi]
	sar	rdx, 63
	sar	rdi, 63
	mov	rsi, qword ptr [rsp + 40]       # 8-byte Reload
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
	and	rdx, rdi
	xor	rdx, r10
	xor	rdx, rcx
	xor	rdx, r15
	shr	rsi
	and	rsi, rdi
	xor	rsi, rax
	xor	rsi, r8
	xor	rsi, r11
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], rsi
	jmp	.LBB1_58
.LBB1_4:
	mov	rdx, qword ptr [rsp + 272]
	mov	r13, r9
	shr	r13
	lea	rbx, [r9 + 1]
	mov	qword ptr [rsp + 88], r9        # 8-byte Spill
	mov	rsi, rbx
	shr	rsi
	lea	rax, [rdx + 8*rsi]
	mov	qword ptr [rsp + 56], rax       # 8-byte Spill
	mov	r14d, ebx
	and	r14d, 1022
	mov	eax, r14d
	lea	r15, [rcx + 8*rax]
	mov	r12, rsi
	shl	r12, 5
	add	r12, rdx
	mov	qword ptr [rsp + 32], r12
	mov	rdx, rdi
	mov	r8, rbp
	mov	r9, rsi
	call	karatsuba
	mov	qword ptr [rsp + 72], r12       # 8-byte Spill
	mov	qword ptr [rsp + 32], r12
	mov	qword ptr [rsp + 64], r15       # 8-byte Spill
	mov	rcx, r15
	lea	r15, [rbp + 8*rsi]
	lea	rdx, [rdi + 8*rsi]
	mov	r8, r15
	mov	qword ptr [rsp + 40], r13       # 8-byte Spill
	mov	r9, r13
	call	karatsuba
	mov	rax, qword ptr [rsp + 88]       # 8-byte Reload
	mov	r9, rax
	cmp	rax, 48
	mov	qword ptr [rsp + 48], rsi       # 8-byte Spill
	jae	.LBB1_6
# %bb.5:
	mov	r15, qword ptr [rsp + 56]       # 8-byte Reload
	jmp	.LBB1_7
.LBB1_6:
	lea	rcx, [8*rsi]
	mov	r10, qword ptr [rsp + 272]
	mov	rax, r10
	sub	rax, rdi
	cmp	rax, 16
	setb	dl
	sub	rax, rcx
	cmp	rax, 16
	setb	al
	mov	r8, rbp
	sub	r8, r10
	cmp	r8, 16
	setb	r8b
	or	r8b, dl
	or	r8b, al
	sub	r15, r10
	cmp	r15, 16
	setb	al
	mov	r15, qword ptr [rsp + 56]       # 8-byte Reload
	mov	rdx, r15
	sub	rdx, rdi
	cmp	rdx, 16
	setb	dl
	or	dl, al
	or	dl, r8b
	mov	rax, r15
	sub	rax, rbp
	cmp	rax, 16
	setb	al
	mov	r8, r10
	sub	r8, rbp
	cmp	r8, 16
	setb	r8b
	or	r8b, al
	or	r8b, dl
	test	r8b, 1
	je	.LBB1_13
.LBB1_7:
	xor	eax, eax
	mov	r12, r9
.LBB1_8:
	mov	rcx, rax
	or	rcx, 1
	test	r12b, 2
	je	.LBB1_10
# %bb.9:
	lea	edx, [8*rax]
	add	rax, qword ptr [rsp + 48]       # 8-byte Folded Reload
	mov	r8, qword ptr [rdi + 8*rax]
	xor	r8, qword ptr [rdi + rdx]
	mov	r9, qword ptr [rsp + 272]
	mov	qword ptr [r9 + rdx], r8
	mov	rax, qword ptr [rbp + 8*rax]
	xor	rax, qword ptr [rbp + rdx]
	mov	qword ptr [r15 + rdx], rax
	mov	rax, rcx
.LBB1_10:
	cmp	qword ptr [rsp + 40], rcx       # 8-byte Folded Reload
	je	.LBB1_16
# %bb.11:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	sub	rcx, rax
	lea	r11d, [8*rax]
	mov	r10, qword ptr [rsp + 48]       # 8-byte Reload
	lea	rdx, [r11 + 8*r10]
	mov	r9, qword ptr [rsp + 272]
	add	rdx, r9
	add	rdx, 8
	lea	r8, [r11 + rbp]
	add	r8, 8
	add	r9, r11
	add	r9, 8
	add	rax, r10
	lea	r10, [8*rax + 8]
	add	r10, rbp
	lea	rax, [rdi + 8*rax]
	add	rax, 8
	add	r11, rdi
	add	r11, 8
	xor	esi, esi
	.p2align	4
.LBB1_12:                               # =>This Inner Loop Header: Depth=1
	mov	r13, qword ptr [rax + 8*rsi - 8]
	xor	r13, qword ptr [r11 + 8*rsi - 8]
	mov	qword ptr [r9 + 8*rsi - 8], r13
	mov	r13, qword ptr [r10 + 8*rsi - 8]
	xor	r13, qword ptr [r8 + 8*rsi - 8]
	mov	qword ptr [rdx + 8*rsi - 8], r13
	mov	r13, qword ptr [rax + 8*rsi]
	xor	r13, qword ptr [r11 + 8*rsi]
	mov	qword ptr [r9 + 8*rsi], r13
	mov	r13, qword ptr [r10 + 8*rsi]
	xor	r13, qword ptr [r8 + 8*rsi]
	mov	qword ptr [rdx + 8*rsi], r13
	add	rsi, 2
	cmp	rcx, rsi
	jne	.LBB1_12
	jmp	.LBB1_16
.LBB1_13:
	mov	rax, qword ptr [rsp + 40]       # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax def $rax
	and	eax, 254
	mov	r12, r9
	lea	rdx, [4*r9]
	and	rdx, -16
	lea	r8, [rcx + rbp]
	add	rcx, rdi
	xor	r9d, r9d
	.p2align	4
.LBB1_14:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdi + r9]
	movups	xmm1, xmmword ptr [rcx + r9]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r10 + r9], xmm1
	movups	xmm0, xmmword ptr [rbp + r9]
	movups	xmm1, xmmword ptr [r8 + r9]
	xorps	xmm1, xmm0
	movups	xmmword ptr [r15 + r9], xmm1
	add	r9, 16
	cmp	rdx, r9
	jne	.LBB1_14
# %bb.15:
	cmp	qword ptr [rsp + 40], rax       # 8-byte Folded Reload
	jne	.LBB1_8
.LBB1_16:
	mov	rax, qword ptr [rsp + 48]       # 8-byte Reload
	mov	r8, r15
	lea	r13, [r15 + 8*rax]
	cmp	qword ptr [rsp + 40], rax       # 8-byte Folded Reload
	mov	rsi, qword ptr [rsp + 272]
	jae	.LBB1_18
# %bb.17:
	mov	rcx, qword ptr [rsp + 40]       # 8-byte Reload
	mov	rax, qword ptr [rdi + 8*rcx]
	mov	qword ptr [rsi + 8*rcx], rax
	mov	rax, qword ptr [rbp + 8*rcx]
	mov	qword ptr [r8 + 8*rcx], rax
.LBB1_18:
	mov	rdx, rsi
	mov	rsi, qword ptr [rsp + 72]       # 8-byte Reload
	mov	qword ptr [rsp + 32], rsi
	mov	rcx, r13
	mov	r15, rdx
	mov	rdi, qword ptr [rsp + 48]       # 8-byte Reload
	mov	r9, rdi
	call	karatsuba
	cmp	r12, 5
	jae	.LBB1_20
# %bb.19:
	xor	eax, eax
	mov	r11, qword ptr [rsp + 80]       # 8-byte Reload
	mov	rbp, qword ptr [rsp + 64]       # 8-byte Reload
	mov	r10, rsi
	mov	rsi, r15
	jmp	.LBB1_25
.LBB1_20:
	mov	rbp, qword ptr [rsp + 64]       # 8-byte Reload
	cmp	r13, rbp
	setb	al
	mov	r11, qword ptr [rsp + 80]       # 8-byte Reload
	cmp	r11, rsi
	setb	cl
	test	al, cl
	mov	r10, rsi
	je	.LBB1_22
# %bb.21:
	xor	eax, eax
	mov	rsi, r15
	jmp	.LBB1_25
.LBB1_22:
	mov	eax, ebx
	and	eax, 1020
	lea	rcx, [8*rbx]
	and	rcx, -32
	mov	rdx, rdi
	shl	rdx, 4
	mov	rsi, r15
	add	rdx, r15
	add	rdx, 16
	xor	r8d, r8d
	.p2align	4
.LBB1_23:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [rdx + r8 - 16]
	movups	xmm1, xmmword ptr [rdx + r8]
	movups	xmm2, xmmword ptr [r11 + r8]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r11 + r8 + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rdx + r8 - 16], xmm2
	movups	xmmword ptr [rdx + r8], xmm0
	add	r8, 32
	cmp	rcx, r8
	jne	.LBB1_23
# %bb.24:
	cmp	r14d, eax
	je	.LBB1_31
.LBB1_25:
	mov	rdx, rbx
	mov	rcx, rax
	and	rdx, 2
	je	.LBB1_28
# %bb.26:
	mov	rcx, rax
	.p2align	4
.LBB1_27:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r11 + 8*rcx]
	xor	qword ptr [r13 + 8*rcx], r8
	inc	rcx
	dec	rdx
	jne	.LBB1_27
.LBB1_28:
	sub	eax, r14d
	cmp	eax, -4
	ja	.LBB1_31
# %bb.29:
	mov	rax, rdi
	shl	rax, 4
	add	rax, rsi
	add	rax, 24
	.p2align	4
.LBB1_30:                               # =>This Inner Loop Header: Depth=1
	mov	rdx, qword ptr [r11 + 8*rcx]
	xor	qword ptr [rax + 8*rcx - 24], rdx
	mov	rdx, qword ptr [r11 + 8*rcx + 8]
	xor	qword ptr [rax + 8*rcx - 16], rdx
	mov	rdx, qword ptr [r11 + 8*rcx + 16]
	xor	qword ptr [rax + 8*rcx - 8], rdx
	mov	rdx, qword ptr [r11 + 8*rcx + 24]
	xor	qword ptr [rax + 8*rcx], rdx
	add	rcx, 4
	cmp	r14, rcx
	jne	.LBB1_30
.LBB1_31:
	mov	eax, r12d
	and	eax, 510
	cmp	r12, 10
	jb	.LBB1_32
# %bb.33:
	mov	r15, qword ptr [rsp + 40]       # 8-byte Reload
	add	r15, rdi
	shl	r15, 4
	lea	rcx, [rsi + r15]
	add	r15, r11
	cmp	r13, r15
	setb	dl
	cmp	rbp, rcx
	setb	cl
	test	dl, cl
	je	.LBB1_35
.LBB1_32:
	xor	ecx, ecx
.LBB1_38:
	mov	r8, r12
	mov	rdx, rcx
	and	r8, 2
	je	.LBB1_41
# %bb.39:
	mov	rdx, rcx
	.p2align	4
.LBB1_40:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [rbp + 8*rdx]
	xor	qword ptr [r13 + 8*rdx], r9
	inc	rdx
	dec	r8
	jne	.LBB1_40
.LBB1_41:
	sub	ecx, eax
	cmp	ecx, -4
	ja	.LBB1_44
# %bb.42:
	mov	r8, rdi
	shl	r8, 4
	lea	rcx, [r11 + r8]
	add	rcx, 24
	add	r8, rsi
	add	r8, 24
	.p2align	4
.LBB1_43:                               # =>This Inner Loop Header: Depth=1
	mov	r9, qword ptr [rcx + 8*rdx - 24]
	xor	qword ptr [r8 + 8*rdx - 24], r9
	mov	r9, qword ptr [rcx + 8*rdx - 16]
	xor	qword ptr [r8 + 8*rdx - 16], r9
	mov	r9, qword ptr [rcx + 8*rdx - 8]
	xor	qword ptr [r8 + 8*rdx - 8], r9
	mov	r9, qword ptr [rcx + 8*rdx]
	xor	qword ptr [r8 + 8*rdx], r9
	add	rdx, 4
	cmp	rax, rdx
	jne	.LBB1_43
	jmp	.LBB1_44
.LBB1_35:
	mov	ecx, r12d
	and	ecx, 508
	lea	rdx, [8*r12]
	and	rdx, -32
	mov	r9, rdi
	shl	r9, 4
	lea	r8, [r11 + r9]
	add	r8, 16
	add	r9, rsi
	add	r9, 16
	xor	r10d, r10d
	.p2align	4
.LBB1_36:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r9 + r10 - 16]
	movups	xmm1, xmmword ptr [r9 + r10]
	movups	xmm2, xmmword ptr [r8 + r10 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r8 + r10]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + r10 - 16], xmm2
	movups	xmmword ptr [r9 + r10], xmm0
	add	r10, 32
	cmp	rdx, r10
	jne	.LBB1_36
# %bb.37:
	cmp	eax, ecx
	mov	r10, qword ptr [rsp + 72]       # 8-byte Reload
	jne	.LBB1_38
.LBB1_44:
	lea	rax, [r11 + 8*rdi]
	cmp	r12, 9
	jb	.LBB1_45
# %bb.46:
	cmp	rax, r10
	jae	.LBB1_49
# %bb.47:
	lea	rcx, [rdi + 2*rdi]
	lea	rcx, [r11 + 8*rcx]
	cmp	r13, rcx
	jae	.LBB1_49
.LBB1_45:
	xor	ecx, ecx
.LBB1_52:
	mov	rdx, rcx
	and	rbx, 2
	je	.LBB1_55
# %bb.53:
	mov	rdx, rcx
	.p2align	4
.LBB1_54:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [r13 + 8*rdx]
	xor	qword ptr [rax + 8*rdx], r8
	inc	rdx
	dec	rbx
	jne	.LBB1_54
.LBB1_55:
	sub	ecx, r14d
	cmp	ecx, -4
	ja	.LBB1_58
# %bb.56:
	lea	rax, [r11 + 8*rdi]
	add	rax, 24
	shl	rdi, 4
	lea	rcx, [rdi + rsi]
	add	rcx, 24
	.p2align	4
.LBB1_57:                               # =>This Inner Loop Header: Depth=1
	mov	r8, qword ptr [rcx + 8*rdx - 24]
	xor	qword ptr [rax + 8*rdx - 24], r8
	mov	r8, qword ptr [rcx + 8*rdx - 16]
	xor	qword ptr [rax + 8*rdx - 16], r8
	mov	r8, qword ptr [rcx + 8*rdx - 8]
	xor	qword ptr [rax + 8*rdx - 8], r8
	mov	r8, qword ptr [rcx + 8*rdx]
	xor	qword ptr [rax + 8*rdx], r8
	add	rdx, 4
	cmp	r14, rdx
	jne	.LBB1_57
	jmp	.LBB1_58
.LBB1_49:
	mov	ecx, ebx
	and	ecx, 1020
	lea	rdx, [8*rbx]
	and	rdx, -32
	mov	r8, rdi
	shl	r8, 4
	add	r8, rsi
	add	r8, 16
	lea	r9, [r11 + 8*rdi]
	add	r9, 16
	xor	r10d, r10d
	.p2align	4
.LBB1_50:                               # =>This Inner Loop Header: Depth=1
	movups	xmm0, xmmword ptr [r9 + r10 - 16]
	movups	xmm1, xmmword ptr [r9 + r10]
	movups	xmm2, xmmword ptr [r8 + r10 - 16]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r8 + r10]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + r10 - 16], xmm2
	movups	xmmword ptr [r9 + r10], xmm0
	add	r10, 32
	cmp	rdx, r10
	jne	.LBB1_50
# %bb.51:
	cmp	r14d, ecx
	jne	.LBB1_52
.LBB1_58:
	.seh_startepilogue
	add	rsp, 168
	pop	rbx
	pop	rbp
	pop	rdi
	pop	rsi
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	.seh_endepilogue
	ret
	.seh_endproc
                                        # -- End function
	.section	.debug$S,"dr"
	.p2align	2, 0x0
	.long	4                               # Debug section magic
	.long	241
	.long	.Ltmp1-.Ltmp0                   # Subsection size
.Ltmp0:
	.short	.Ltmp3-.Ltmp2                   # Record length
.Ltmp2:
	.short	4353                            # Record kind: S_OBJNAME
	.long	0                               # Signature
	.byte	0                               # Object name
	.p2align	2, 0x0
.Ltmp3:
	.short	.Ltmp5-.Ltmp4                   # Record length
.Ltmp4:
	.short	4412                            # Record kind: S_COMPILE3
	.long	0                               # Flags and language
	.short	208                             # CPUType
	.short	22                              # Frontend version
	.short	1
	.short	2
	.short	0
	.short	22012                           # Backend version
	.short	0
	.short	0
	.short	0
	.asciz	"clang version 22.1.2 (https://github.com/llvm/llvm-project 1ab49a973e210e97d61e5db6557180dcb92c3e98)" # Null-terminated compiler version string
	.p2align	2, 0x0
.Ltmp5:
.Ltmp1:
	.p2align	2, 0x0
	.addrsig
