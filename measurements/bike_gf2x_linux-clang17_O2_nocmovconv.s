	.text
	.intel_syntax noprefix
	.file	"gf2x_mul_base_portable.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function gf2x_mul_base_port
.LCPI0_0:
	.quad	6                               # 0x6
	.quad	12                              # 0xc
.LCPI0_1:
	.quad	3                               # 0x3
	.quad	3                               # 0x3
.LCPI0_2:
	.quad	7                               # 0x7
	.quad	7                               # 0x7
.LCPI0_3:
	.quad	1                               # 0x1
	.quad	1                               # 0x1
.LCPI0_4:
	.quad	-2                              # 0xfffffffffffffffe
	.quad	-2                              # 0xfffffffffffffffe
.LCPI0_5:
	.quad	2                               # 0x2
	.quad	2                               # 0x2
.LCPI0_6:
	.quad	-3                              # 0xfffffffffffffffd
	.quad	-3                              # 0xfffffffffffffffd
.LCPI0_7:
	.quad	-4                              # 0xfffffffffffffffc
	.quad	-4                              # 0xfffffffffffffffc
.LCPI0_8:
	.quad	4                               # 0x4
	.quad	4                               # 0x4
.LCPI0_9:
	.quad	-5                              # 0xfffffffffffffffb
	.quad	-5                              # 0xfffffffffffffffb
.LCPI0_10:
	.quad	5                               # 0x5
	.quad	5                               # 0x5
.LCPI0_11:
	.quad	-6                              # 0xfffffffffffffffa
	.quad	-6                              # 0xfffffffffffffffa
.LCPI0_12:
	.quad	6                               # 0x6
	.quad	6                               # 0x6
.LCPI0_13:
	.quad	64                              # 0x40
	.quad	64                              # 0x40
.LCPI0_14:
	.quad	61                              # 0x3d
	.quad	61                              # 0x3d
.LCPI0_15:
	.quad	12                              # 0xc
	.quad	12                              # 0xc
	.text
	.globl	gf2x_mul_base_port
	.p2align	4, 0x90
	.type	gf2x_mul_base_port,@function
gf2x_mul_base_port:                     # @gf2x_mul_base_port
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
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	rcx, qword ptr [rsi]
	mov	rax, qword ptr [rdx]
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	mov	r15, rcx
	mov	r12, rcx
	mov	qword ptr [rsp + 8], rcx        # 8-byte Spill
	shr	r15, 3
	movabs	r10, 2305843009213693951
	and	r10, rax
	lea	rdx, [r10 + r10]
	mov	qword ptr [rsp - 128], rdx      # 8-byte Spill
	xor	rdx, r10
	mov	rax, rdx
	shr	rax, 60
	mov	qword ptr [rsp + 24], r15       # 8-byte Spill
                                        # kill: def $r15d killed $r15d killed $r15 def $r15
	and	r15d, 7
	xor	ecx, ecx
	cmp	r15, 7
	sete	cl
	mov	rsi, rcx
	neg	rsi
	mov	qword ptr [rsp - 16], rsi       # 8-byte Spill
	neg	ecx
	and	ecx, eax
	lea	rsi, [r15 - 6]
	mov	r8d, 6
	sub	r8, r15
	xor	r11d, r11d
	or	r8, rsi
	setns	r11b
	mov	rsi, r11
	neg	rsi
	mov	qword ptr [rsp - 32], rsi       # 8-byte Spill
	neg	r11d
	and	r11d, eax
	mov	r8, r10
	shr	r8, 59
	lea	rsi, [r15 - 5]
	mov	r9d, 5
	sub	r9, r15
	xor	eax, eax
	or	r9, rsi
	setns	al
	mov	rsi, rax
	neg	rsi
	mov	qword ptr [rsp - 48], rsi       # 8-byte Spill
	neg	eax
	and	eax, r8d
	mov	r9d, 4
	sub	r9, r15
	lea	rbx, [r15 - 4]
	xor	esi, esi
	or	r9, rbx
	setns	sil
	mov	r9, rsi
	neg	esi
	and	esi, r8d
	neg	r9
	mov	qword ptr [rsp - 64], r9        # 8-byte Spill
	mov	r8, r10
	shr	r8, 60
	mov	ebx, 3
	sub	rbx, r15
	lea	r14, [r15 - 3]
	xor	r9d, r9d
	or	rbx, r14
	setns	r9b
	mov	rbx, r9
	neg	rbx
	mov	qword ptr [rsp - 80], rbx       # 8-byte Spill
	neg	r9d
	and	r9d, r8d
	mov	ebx, 2
	sub	rbx, r15
	lea	r14, [r15 - 2]
	xor	r13d, r13d
	or	rbx, r14
	setns	r13b
	mov	rbx, r13
	neg	r13d
	and	r13d, r8d
	xor	r13d, r9d
	xor	esi, eax
	xor	esi, r13d
	xor	r11d, ecx
	xor	r11d, esi
	neg	rbx
	mov	qword ptr [rsp - 112], rbx      # 8-byte Spill
	mov	r8d, r12d
	and	r8d, 7
	lea	rcx, [rdx + rdx]
	mov	rbp, rcx
	xor	rbp, r10
	xor	r13d, r13d
	cmp	r8, 7
	mov	eax, 0
	cmove	rax, rbp
	mov	qword ptr [rsp - 96], rax       # 8-byte Spill
	mov	eax, 6
	sub	rax, r8
	lea	rsi, [r8 - 6]
	or	rax, rsi
	cmovs	rcx, r13
	mov	eax, 5
	sub	rax, r8
	lea	r14, [4*r10]
	mov	rbx, r14
	xor	rbx, r10
	lea	rsi, [r8 - 5]
	or	rax, rsi
	mov	rax, rbx
	cmovs	rax, r13
	mov	esi, 4
	sub	rsi, r8
	lea	r9, [r8 - 4]
	or	rsi, r9
	cmovs	r14, r13
	mov	esi, 3
	sub	rsi, r8
	lea	r9, [r8 - 3]
	or	rsi, r9
	mov	rsi, rdx
	cmovs	rsi, r13
	mov	r9d, 2
	sub	r9, r8
	lea	r12, [r8 - 2]
	or	r9, r12
	mov	r9, qword ptr [rsp - 128]       # 8-byte Reload
	cmovs	r9, r13
	mov	qword ptr [rsp - 128], r9       # 8-byte Spill
	mov	r9d, 1
	sub	r9, r8
	dec	r8
	or	r8, r9
	mov	r8, r10
	cmovs	r8, r13
	mov	r9d, 1
	sub	r9, r15
	dec	r15
	or	r15, r9
	mov	r9, qword ptr [rsp + 8]         # 8-byte Reload
	mov	r12, qword ptr [rsp + 16]       # 8-byte Reload
	lea	r15, [8*r12]
	cmovs	r15, r13
	movq	xmm1, r10
	mov	r10, r12
	xor	r8, qword ptr [rsp - 128]       # 8-byte Folded Reload
	xor	r8, r15
	xor	r8, rsi
	mov	rsi, r12
	shl	rsi, 4
	and	rsi, qword ptr [rsp - 112]      # 8-byte Folded Reload
	xor	rsi, r8
	lea	r8, [8*rdx]
	and	r8, qword ptr [rsp - 80]        # 8-byte Folded Reload
	xor	r8, r14
	xor	r8, rsi
	mov	rsi, r12
	shl	rsi, 5
	and	rsi, qword ptr [rsp - 64]       # 8-byte Folded Reload
	xor	rsi, rax
	movq	xmm2, rbx
	lea	rax, [8*rbx]
	and	rax, qword ptr [rsp - 48]       # 8-byte Folded Reload
	xor	rax, rsi
	xor	rax, r8
	movq	xmm5, rdx
	shl	rdx, 4
	and	rdx, qword ptr [rsp - 32]       # 8-byte Folded Reload
	xor	rdx, rcx
	xor	rdx, qword ptr [rsp - 96]       # 8-byte Folded Reload
	lea	rcx, [8*rbp]
	and	rcx, qword ptr [rsp - 16]       # 8-byte Folded Reload
	xor	rcx, rdx
	xor	rcx, rax
	movd	xmm11, r11d
	movq	xmm0, rcx
	movq	xmm3, r9
	pshufd	xmm3, xmm3, 68                  # xmm3 = xmm3[0,1,0,1]
	movdqa	xmmword ptr [rsp + 32], xmm3    # 16-byte Spill
	pshufd	xmm1, xmm1, 68                  # xmm1 = xmm1[0,1,0,1]
	movdqa	xmm3, xmm1
	paddq	xmm3, xmm1
	movdqa	xmmword ptr [rsp - 64], xmm3    # 16-byte Spill
	pshufd	xmm3, xmm5, 68                  # xmm3 = xmm5[0,1,0,1]
	movdqa	xmmword ptr [rsp - 48], xmm1    # 16-byte Spill
	psllq	xmm1, 2
	movdqa	xmmword ptr [rsp - 96], xmm1    # 16-byte Spill
	pshufd	xmm1, xmm2, 68                  # xmm1 = xmm2[0,1,0,1]
	movdqa	xmmword ptr [rsp - 112], xmm1   # 16-byte Spill
	movdqa	xmmword ptr [rsp - 80], xmm3    # 16-byte Spill
	paddq	xmm3, xmm3
	movdqa	xmmword ptr [rsp + 64], xmm3    # 16-byte Spill
	movq	xmm1, rbp
	pshufd	xmm1, xmm1, 68                  # xmm1 = xmm1[0,1,0,1]
	movdqa	xmmword ptr [rsp + 48], xmm1    # 16-byte Spill
	movdqa	xmm10, xmmword ptr [rip + .LCPI0_0] # xmm10 = [6,12]
	mov	esi, 10
	movdqa	xmm12, xmmword ptr [rip + .LCPI0_11] # xmm12 = [18446744073709551610,18446744073709551610]
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm3, xmm10
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_1] # xmm7 = [3,3]
	paddq	xmm3, xmm7
	movdqa	xmmword ptr [rsp - 128], xmm3   # 16-byte Spill
	movdqa	xmm15, xmmword ptr [rsp + 32]   # 16-byte Reload
	movdqa	xmm2, xmm15
	psrlq	xmm2, xmm10
	pshufd	xmm4, xmm10, 238                # xmm4 = xmm10[2,3,2,3]
	movdqa	xmmword ptr [rsp - 16], xmm4    # 16-byte Spill
	movdqa	xmm1, xmm15
	psrlq	xmm1, xmm4
	movsd	xmm1, xmm2                      # xmm1 = xmm2[0],xmm1[1]
	movapd	xmm4, xmmword ptr [rip + .LCPI0_2] # xmm4 = [7,7]
	andpd	xmm1, xmm4
	movdqa	xmm2, xmm15
	psrlq	xmm2, xmm3
	pshufd	xmm3, xmm3, 238                 # xmm3 = xmm3[2,3,2,3]
	movdqa	xmmword ptr [rsp - 32], xmm3    # 16-byte Spill
	psrlq	xmm15, xmm3
	movsd	xmm15, xmm2                     # xmm15 = xmm2[0],xmm15[1]
	andpd	xmm15, xmm4
	movapd	xmm2, xmm1
	pcmpeqd	xmm4, xmm4
	paddq	xmm2, xmm4
	movdqa	xmm9, xmmword ptr [rip + .LCPI0_3] # xmm9 = [1,1]
	movdqa	xmm5, xmm9
	psubq	xmm5, xmm1
	por	xmm5, xmm2
	pshufd	xmm2, xmm5, 245                 # xmm2 = xmm5[1,1,3,3]
	pcmpgtd	xmm2, xmm4
	movdqa	xmm3, xmmword ptr [rsp - 48]    # 16-byte Reload
	pand	xmm2, xmm3
	movapd	xmm5, xmm15
	paddq	xmm5, xmm4
	psubq	xmm9, xmm15
	por	xmm9, xmm5
	pshufd	xmm9, xmm9, 245                 # xmm9 = xmm9[1,1,3,3]
	pcmpgtd	xmm9, xmm4
	pand	xmm9, xmm3
	movdqa	xmm5, xmm1
	movdqa	xmm8, xmmword ptr [rip + .LCPI0_4] # xmm8 = [18446744073709551614,18446744073709551614]
	paddq	xmm5, xmm8
	movdqa	xmm14, xmmword ptr [rip + .LCPI0_5] # xmm14 = [2,2]
	movdqa	xmm3, xmm14
	psubq	xmm3, xmm1
	por	xmm3, xmm5
	pshufd	xmm5, xmm3, 245                 # xmm5 = xmm3[1,1,3,3]
	pcmpgtd	xmm5, xmm4
	movdqa	xmm6, xmmword ptr [rsp - 64]    # 16-byte Reload
	pand	xmm5, xmm6
	pxor	xmm5, xmm2
	movdqa	xmm2, xmm15
	paddq	xmm2, xmm8
	movdqa	xmm3, xmm14
	psubq	xmm3, xmm15
	por	xmm3, xmm2
	pshufd	xmm2, xmm3, 245                 # xmm2 = xmm3[1,1,3,3]
	pcmpgtd	xmm2, xmm4
	pand	xmm2, xmm6
	pxor	xmm2, xmm9
	movdqa	xmm3, xmm1
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_6] # xmm6 = [18446744073709551613,18446744073709551613]
	paddq	xmm3, xmm6
	movdqa	xmm9, xmm7
	psubq	xmm9, xmm1
	por	xmm9, xmm3
	pshufd	xmm3, xmm9, 245                 # xmm3 = xmm9[1,1,3,3]
	pcmpgtd	xmm3, xmm4
	movdqa	xmm8, xmmword ptr [rsp - 80]    # 16-byte Reload
	pand	xmm3, xmm8
	movdqa	xmm9, xmm15
	paddq	xmm9, xmm6
	movdqa	xmm6, xmm7
	psubq	xmm6, xmm15
	por	xmm6, xmm9
	pshufd	xmm6, xmm6, 245                 # xmm6 = xmm6[1,1,3,3]
	pcmpgtd	xmm6, xmm4
	pand	xmm6, xmm8
	movdqa	xmm9, xmm1
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_7] # xmm7 = [18446744073709551612,18446744073709551612]
	paddq	xmm9, xmm7
	movdqa	xmm14, xmmword ptr [rip + .LCPI0_8] # xmm14 = [4,4]
	movdqa	xmm8, xmm14
	psubq	xmm8, xmm1
	por	xmm8, xmm9
	pshufd	xmm9, xmm8, 245                 # xmm9 = xmm8[1,1,3,3]
	pcmpgtd	xmm9, xmm4
	movdqa	xmm8, xmmword ptr [rsp - 96]    # 16-byte Reload
	pand	xmm9, xmm8
	pxor	xmm9, xmm3
	pxor	xmm9, xmm5
	movdqa	xmm3, xmm15
	paddq	xmm3, xmm7
	movdqa	xmm5, xmm14
	psubq	xmm5, xmm15
	por	xmm5, xmm3
	pshufd	xmm5, xmm5, 245                 # xmm5 = xmm5[1,1,3,3]
	pcmpgtd	xmm5, xmm4
	pand	xmm5, xmm8
	pxor	xmm5, xmm6
	pxor	xmm5, xmm2
	movdqa	xmm2, xmm1
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_9] # xmm6 = [18446744073709551611,18446744073709551611]
	paddq	xmm2, xmm6
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_10] # xmm7 = [5,5]
	movdqa	xmm3, xmm7
	psubq	xmm3, xmm1
	por	xmm3, xmm2
	pshufd	xmm2, xmm3, 245                 # xmm2 = xmm3[1,1,3,3]
	pcmpgtd	xmm2, xmm4
	movdqa	xmm14, xmmword ptr [rsp - 112]  # 16-byte Reload
	pand	xmm2, xmm14
	movdqa	xmm3, xmm15
	paddq	xmm3, xmm6
	movdqa	xmm6, xmm7
	psubq	xmm6, xmm15
	por	xmm6, xmm3
	movdqa	xmm3, xmm1
	paddq	xmm3, xmm12
	movdqa	xmm13, xmmword ptr [rip + .LCPI0_12] # xmm13 = [6,6]
	movdqa	xmm8, xmm13
	psubq	xmm8, xmm1
	por	xmm8, xmm3
	pshufd	xmm3, xmm8, 245                 # xmm3 = xmm8[1,1,3,3]
	pcmpgtd	xmm3, xmm4
	movdqa	xmm7, xmmword ptr [rsp + 64]    # 16-byte Reload
	pand	xmm3, xmm7
	pxor	xmm3, xmm2
	movdqa	xmm2, xmm15
	paddq	xmm2, xmm12
	psubq	xmm13, xmm15
	por	xmm13, xmm2
	pshufd	xmm2, xmm6, 245                 # xmm2 = xmm6[1,1,3,3]
	pcmpgtd	xmm2, xmm4
	pand	xmm2, xmm14
	pshufd	xmm6, xmm13, 245                # xmm6 = xmm13[1,1,3,3]
	pcmpgtd	xmm6, xmm4
	pand	xmm6, xmm7
	pxor	xmm6, xmm2
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_2] # xmm4 = [7,7]
	pcmpeqd	xmm1, xmm4
	pshufd	xmm2, xmm1, 177                 # xmm2 = xmm1[1,0,3,2]
	movdqa	xmm7, xmmword ptr [rsp + 48]    # 16-byte Reload
	pand	xmm1, xmm7
	pand	xmm1, xmm2
	pxor	xmm1, xmm3
	pxor	xmm1, xmm9
	pcmpeqd	xmm15, xmm4
	pshufd	xmm2, xmm15, 177                # xmm2 = xmm15[1,0,3,2]
	pand	xmm15, xmm7
	pand	xmm15, xmm2
	pxor	xmm15, xmm6
	pxor	xmm15, xmm5
	movdqa	xmm2, xmm1
	psllq	xmm2, xmmword ptr [rsp - 16]    # 16-byte Folded Reload
	movdqa	xmm3, xmm1
	psllq	xmm3, xmm10
	movsd	xmm2, xmm3                      # xmm2 = xmm3[0],xmm2[1]
	xorpd	xmm2, xmm0
	movdqa	xmm3, xmm15
	psllq	xmm3, xmmword ptr [rsp - 128]   # 16-byte Folded Reload
	movdqa	xmm0, xmm15
	psllq	xmm0, xmmword ptr [rsp - 32]    # 16-byte Folded Reload
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_13] # xmm5 = [64,64]
	psubq	xmm5, xmm10
	movdqa	xmm6, xmm1
	psrlq	xmm6, xmm5
	pshufd	xmm5, xmm5, 238                 # xmm5 = xmm5[2,3,2,3]
	psrlq	xmm1, xmm5
	movsd	xmm1, xmm6                      # xmm1 = xmm6[0],xmm1[1]
	xorpd	xmm1, xmm11
	movsd	xmm0, xmm3                      # xmm0 = xmm3[0],xmm0[1]
	xorpd	xmm0, xmm2
	movdqa	xmm2, xmmword ptr [rip + .LCPI0_14] # xmm2 = [61,61]
	psubq	xmm2, xmm10
	movdqa	xmm3, xmm15
	psrlq	xmm3, xmm2
	pshufd	xmm2, xmm2, 238                 # xmm2 = xmm2[2,3,2,3]
	psrlq	xmm15, xmm2
	movsd	xmm15, xmm3                     # xmm15 = xmm3[0],xmm15[1]
	movapd	xmm11, xmm15
	xorpd	xmm11, xmm1
	paddq	xmm10, xmmword ptr [rip + .LCPI0_15]
	add	rsi, -2
	jne	.LBB0_1
# %bb.2:
	pshufd	xmm1, xmm0, 238                 # xmm1 = xmm0[2,3,2,3]
	pxor	xmm1, xmm0
	movq	rcx, xmm1
	pshufd	xmm0, xmm11, 238                # xmm0 = xmm11[2,3,2,3]
	pxor	xmm0, xmm11
	movq	rax, xmm0
	lea	rdx, [4*r10]
	sar	rdx, 63
	mov	rsi, r9
	shl	rsi, 61
	and	rsi, rdx
	mov	r11, qword ptr [rsp + 24]       # 8-byte Reload
	and	r11, rdx
	lea	rdx, [r10 + r10]
	sar	rdx, 63
	mov	r8, r9
	shl	r8, 62
	and	r8, rdx
	xor	r8, rsi
	mov	rsi, r9
	shr	rsi, 2
	and	rsi, rdx
	xor	rsi, r11
	sar	r10, 63
	mov	rdx, r9
	shl	rdx, 63
	and	rdx, r10
	xor	rdx, r8
	xor	rdx, rcx
	shr	r9
	and	r9, r10
	xor	r9, rsi
	xor	r9, rax
	mov	qword ptr [rdi], rdx
	mov	qword ptr [rdi + 8], r9
	add	rsp, 88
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
.Lfunc_end0:
	.size	gf2x_mul_base_port, .Lfunc_end0-gf2x_mul_base_port
	.cfi_endproc
                                        # -- End function
	.globl	gf2x_sqr_port                   # -- Begin function gf2x_sqr_port
	.p2align	4, 0x90
	.type	gf2x_sqr_port,@function
gf2x_sqr_port:                          # @gf2x_sqr_port
	.cfi_startproc
# %bb.0:
	push	r15
	.cfi_def_cfa_offset 16
	push	r14
	.cfi_def_cfa_offset 24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset rbx, -32
	.cfi_offset r14, -24
	.cfi_offset r15, -16
	mov	rbx, rsi
	mov	r14, rdi
	xor	r15d, r15d
	.p2align	4, 0x90
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	lea	rdx, [rbx + r15]
	mov	rdi, r14
	mov	rsi, rdx
	call	gf2x_mul_base_port
	add	r15, 8
	add	r14, 16
	cmp	r15, 1544
	jne	.LBB1_1
# %bb.2:
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end1:
	.size	gf2x_sqr_port, .Lfunc_end1-gf2x_sqr_port
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 17.0.6 (++20231208085813+6009708b4367-1~exp1~20231208085906.81)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
