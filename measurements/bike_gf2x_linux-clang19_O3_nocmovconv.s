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
	mov	r15, qword ptr [rsi]
	mov	qword ptr [rsp + 64], r15       # 8-byte Spill
	mov	rbp, qword ptr [rdx]
	shr	r15, 3
	mov	qword ptr [rsp + 80], r15       # 8-byte Spill
                                        # kill: def $r15d killed $r15d killed $r15 def $r15
	and	r15d, 7
	movabs	r14, 2305843009213693951
	and	r14, rbp
	lea	rax, [r14 + r14]
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	mov	rcx, rax
	xor	rcx, r14
	lea	r10, [rcx + rcx]
	mov	qword ptr [rsp - 64], r10       # 8-byte Spill
	mov	r11, rcx
	mov	r13, rcx
	mov	qword ptr [rsp + 56], rcx       # 8-byte Spill
	shr	r11, 60
	mov	esi, 6
	sub	rsi, r15
	mov	ecx, 5
	sub	rcx, r15
	xor	r10, r14
	mov	qword ptr [rsp - 80], r10       # 8-byte Spill
	lea	rax, [4*r14]
	mov	qword ptr [rsp - 48], rax       # 8-byte Spill
	xor	rax, r14
	mov	qword ptr [rsp - 96], rax       # 8-byte Spill
	mov	r9, r14
	shr	r9, 59
	mov	edx, 4
	sub	rdx, r15
	mov	r12d, 3
	sub	r12, r15
	mov	rbx, r14
	shr	rbx, 60
	mov	eax, 2
	sub	rax, r15
	mov	qword ptr [rsp + 72], rbp       # 8-byte Spill
	mov	r8, rbp
	shl	r8, 4
	mov	qword ptr [rsp - 128], r8       # 8-byte Spill
	shl	rbp, 5
	mov	qword ptr [rsp - 112], rbp      # 8-byte Spill
	mov	r8, r13
	shl	r8, 4
	mov	r13, r8
	cmp	r15, 7
	mov	r8d, 0
	cmove	r8, r11
	lea	rbp, [8*r10]
	mov	r10d, 0
	cmovne	rbp, r10
	mov	qword ptr [rsp + 32], rbp       # 8-byte Spill
	lea	rbp, [r15 - 6]
	or	rsi, rbp
	mov	r10d, 0
	cmovs	r11, r10
	cmovs	r13, r10
	mov	qword ptr [rsp], r13            # 8-byte Spill
	lea	rsi, [r15 - 5]
	or	rcx, rsi
	mov	ecx, 0
	cmovns	rcx, r9
	mov	r13, qword ptr [rsp - 96]       # 8-byte Reload
	lea	rsi, [8*r13]
	cmovs	rsi, r10
	mov	qword ptr [rsp - 16], rsi       # 8-byte Spill
	lea	rsi, [r15 - 4]
	or	rdx, rsi
	cmovs	r9, r10
	mov	rdx, qword ptr [rsp - 112]      # 8-byte Reload
	cmovs	rdx, r10
	mov	qword ptr [rsp - 112], rdx      # 8-byte Spill
	lea	rdx, [r15 - 3]
	or	r12, rdx
	mov	edx, 0
	cmovns	rdx, rbx
	mov	rbp, qword ptr [rsp + 56]       # 8-byte Reload
	lea	rsi, [8*rbp]
	cmovs	rsi, r10
	mov	qword ptr [rsp - 32], rsi       # 8-byte Spill
	lea	rsi, [r15 - 2]
	or	rax, rsi
	cmovs	rbx, r10
	mov	rsi, qword ptr [rsp - 128]      # 8-byte Reload
	cmovs	rsi, r10
	xor	r10d, r10d
	xor	rbx, rdx
	xor	r9, rcx
	xor	r9, rbx
	xor	r11, r8
	xor	r11, r9
	mov	qword ptr [rsp - 128], r11      # 8-byte Spill
	mov	r11, qword ptr [rsp + 64]       # 8-byte Reload
	mov	eax, r11d
	and	eax, 7
	cmp	rax, 7
	mov	ebx, 0
	cmove	rbx, qword ptr [rsp - 80]       # 8-byte Folded Reload
	mov	ecx, 6
	sub	rcx, rax
	lea	rdx, [rax - 6]
	or	rcx, rdx
	mov	r8, qword ptr [rsp - 64]        # 8-byte Reload
	cmovs	r8, r10
	mov	ecx, 5
	sub	rcx, rax
	lea	rdx, [rax - 5]
	or	rcx, rdx
	mov	r12, r13
	cmovs	r12, r10
	mov	ecx, 4
	sub	rcx, rax
	lea	rdx, [rax - 4]
	or	rcx, rdx
	mov	r13, qword ptr [rsp - 48]       # 8-byte Reload
	cmovs	r13, r10
	mov	ecx, 3
	sub	rcx, rax
	lea	rdx, [rax - 3]
	or	rcx, rdx
	mov	r9, rbp
	cmovs	r9, r10
	mov	ecx, 2
	sub	rcx, rax
	lea	rdx, [rax - 2]
	or	rcx, rdx
	mov	rdx, qword ptr [rsp + 16]       # 8-byte Reload
	cmovs	rdx, r10
	mov	ecx, 1
	sub	rcx, rax
	dec	rax
	or	rax, rcx
	mov	rax, r14
	cmovs	rax, r10
	mov	ecx, 1
	sub	rcx, r15
	dec	r15
	or	r15, rcx
	movq	xmm1, r14
	mov	r14, qword ptr [rsp + 72]       # 8-byte Reload
	movq	xmm2, rbp
	movq	xmm4, qword ptr [rsp - 96]      # 8-byte Folded Reload
                                        # xmm4 = mem[0],zero
	lea	rcx, [8*r14]
	cmovs	rcx, r10
	xor	rax, rdx
	xor	rax, rcx
	xor	r9, rsi
	xor	r9, rax
	mov	rax, r13
	xor	rax, qword ptr [rsp - 32]       # 8-byte Folded Reload
	xor	rax, qword ptr [rsp - 112]      # 8-byte Folded Reload
	xor	rax, r9
	mov	r9, r11
	xor	r12, qword ptr [rsp - 16]       # 8-byte Folded Reload
	xor	r12, r8
	xor	r12, qword ptr [rsp]            # 8-byte Folded Reload
	xor	r12, rax
	xor	rbx, qword ptr [rsp + 32]       # 8-byte Folded Reload
	xor	rbx, r12
	movsd	xmm11, qword ptr [rsp - 128]    # 8-byte Reload
                                        # xmm11 = mem[0],zero
	movq	xmm0, rbx
	movq	xmm3, r11
	pshufd	xmm3, xmm3, 68                  # xmm3 = xmm3[0,1,0,1]
	movdqa	xmmword ptr [rsp - 32], xmm3    # 16-byte Spill
	pshufd	xmm1, xmm1, 68                  # xmm1 = xmm1[0,1,0,1]
	movdqa	xmm3, xmm1
	paddq	xmm3, xmm1
	movdqa	xmmword ptr [rsp + 16], xmm3    # 16-byte Spill
	pshufd	xmm2, xmm2, 68                  # xmm2 = xmm2[0,1,0,1]
	movdqa	xmmword ptr [rsp + 32], xmm1    # 16-byte Spill
	psllq	xmm1, 2
	movdqa	xmmword ptr [rsp - 16], xmm1    # 16-byte Spill
	pshufd	xmm1, xmm4, 68                  # xmm1 = xmm4[0,1,0,1]
	movdqa	xmmword ptr [rsp - 128], xmm1   # 16-byte Spill
	movdqa	xmmword ptr [rsp], xmm2         # 16-byte Spill
	paddq	xmm2, xmm2
	movdqa	xmmword ptr [rsp - 48], xmm2    # 16-byte Spill
	movq	xmm1, qword ptr [rsp - 80]      # 8-byte Folded Reload
                                        # xmm1 = mem[0],zero
	pshufd	xmm1, xmm1, 68                  # xmm1 = xmm1[0,1,0,1]
	movdqa	xmmword ptr [rsp - 64], xmm1    # 16-byte Spill
	movdqa	xmm10, xmmword ptr [rip + .LCPI0_0] # xmm10 = [6,12]
	mov	esi, 10
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm3, xmm10
	movdqa	xmm13, xmmword ptr [rip + .LCPI0_1] # xmm13 = [3,3]
	paddq	xmm3, xmm13
	movdqa	xmmword ptr [rsp - 112], xmm3   # 16-byte Spill
	movdqa	xmm15, xmmword ptr [rsp - 32]   # 16-byte Reload
	movdqa	xmm2, xmm15
	psrlq	xmm2, xmm10
	pshufd	xmm4, xmm10, 238                # xmm4 = xmm10[2,3,2,3]
	movdqa	xmmword ptr [rsp - 96], xmm4    # 16-byte Spill
	movdqa	xmm1, xmm15
	psrlq	xmm1, xmm4
	movsd	xmm1, xmm2                      # xmm1 = xmm2[0],xmm1[1]
	movapd	xmm4, xmmword ptr [rip + .LCPI0_2] # xmm4 = [7,7]
	andpd	xmm1, xmm4
	movdqa	xmm2, xmm15
	psrlq	xmm2, xmm3
	pshufd	xmm3, xmm3, 238                 # xmm3 = xmm3[2,3,2,3]
	movdqa	xmmword ptr [rsp - 80], xmm3    # 16-byte Spill
	psrlq	xmm15, xmm3
	movsd	xmm15, xmm2                     # xmm15 = xmm2[0],xmm15[1]
	andpd	xmm15, xmm4
	movapd	xmm2, xmm1
	pcmpeqd	xmm6, xmm6
	paddq	xmm2, xmm6
	movdqa	xmm12, xmmword ptr [rip + .LCPI0_3] # xmm12 = [1,1]
	movdqa	xmm4, xmm12
	psubq	xmm4, xmm1
	por	xmm4, xmm2
	pshufd	xmm2, xmm4, 245                 # xmm2 = xmm4[1,1,3,3]
	pcmpgtd	xmm2, xmm6
	movdqa	xmm3, xmmword ptr [rsp + 32]    # 16-byte Reload
	pand	xmm2, xmm3
	movapd	xmm4, xmm15
	paddq	xmm4, xmm6
	psubq	xmm12, xmm15
	por	xmm12, xmm4
	pshufd	xmm4, xmm12, 245                # xmm4 = xmm12[1,1,3,3]
	pcmpgtd	xmm4, xmm6
	pand	xmm4, xmm3
	movdqa	xmm12, xmm1
	movdqa	xmm8, xmmword ptr [rip + .LCPI0_4] # xmm8 = [18446744073709551614,18446744073709551614]
	paddq	xmm12, xmm8
	movdqa	xmm14, xmmword ptr [rip + .LCPI0_5] # xmm14 = [2,2]
	movdqa	xmm3, xmm14
	psubq	xmm3, xmm1
	por	xmm3, xmm12
	pshufd	xmm12, xmm3, 245                # xmm12 = xmm3[1,1,3,3]
	pcmpgtd	xmm12, xmm6
	movdqa	xmm5, xmmword ptr [rsp + 16]    # 16-byte Reload
	pand	xmm12, xmm5
	pxor	xmm12, xmm2
	movdqa	xmm2, xmm15
	paddq	xmm2, xmm8
	movdqa	xmm3, xmm14
	psubq	xmm3, xmm15
	por	xmm3, xmm2
	pshufd	xmm2, xmm3, 245                 # xmm2 = xmm3[1,1,3,3]
	pcmpgtd	xmm2, xmm6
	pand	xmm2, xmm5
	pxor	xmm2, xmm4
	movdqa	xmm3, xmm1
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_6] # xmm5 = [18446744073709551613,18446744073709551613]
	paddq	xmm3, xmm5
	movdqa	xmm4, xmm13
	psubq	xmm4, xmm1
	por	xmm4, xmm3
	pshufd	xmm3, xmm4, 245                 # xmm3 = xmm4[1,1,3,3]
	pcmpgtd	xmm3, xmm6
	movdqa	xmm8, xmmword ptr [rsp]         # 16-byte Reload
	pand	xmm3, xmm8
	movdqa	xmm4, xmm15
	paddq	xmm4, xmm5
	movdqa	xmm5, xmm13
	psubq	xmm5, xmm15
	por	xmm5, xmm4
	pshufd	xmm5, xmm5, 245                 # xmm5 = xmm5[1,1,3,3]
	pcmpgtd	xmm5, xmm6
	pand	xmm5, xmm8
	movdqa	xmm4, xmm1
	movdqa	xmm13, xmmword ptr [rip + .LCPI0_7] # xmm13 = [18446744073709551612,18446744073709551612]
	paddq	xmm4, xmm13
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_8] # xmm7 = [4,4]
	movdqa	xmm8, xmm7
	psubq	xmm8, xmm1
	por	xmm8, xmm4
	pshufd	xmm4, xmm8, 245                 # xmm4 = xmm8[1,1,3,3]
	pcmpgtd	xmm4, xmm6
	movdqa	xmm14, xmmword ptr [rsp - 16]   # 16-byte Reload
	pand	xmm4, xmm14
	pxor	xmm4, xmm3
	pxor	xmm4, xmm12
	movdqa	xmm3, xmm15
	paddq	xmm3, xmm13
	psubq	xmm7, xmm15
	por	xmm7, xmm3
	pshufd	xmm12, xmm7, 245                # xmm12 = xmm7[1,1,3,3]
	pcmpgtd	xmm12, xmm6
	pand	xmm12, xmm14
	pxor	xmm12, xmm5
	pxor	xmm12, xmm2
	movdqa	xmm2, xmm1
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_9] # xmm5 = [18446744073709551611,18446744073709551611]
	paddq	xmm2, xmm5
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_10] # xmm7 = [5,5]
	movdqa	xmm3, xmm7
	psubq	xmm3, xmm1
	por	xmm3, xmm2
	pshufd	xmm2, xmm3, 245                 # xmm2 = xmm3[1,1,3,3]
	pcmpgtd	xmm2, xmm6
	movdqa	xmm14, xmmword ptr [rsp - 128]  # 16-byte Reload
	pand	xmm2, xmm14
	movdqa	xmm3, xmm15
	paddq	xmm3, xmm5
	movdqa	xmm5, xmm7
	psubq	xmm5, xmm15
	por	xmm5, xmm3
	movdqa	xmm3, xmm1
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_11] # xmm7 = [18446744073709551610,18446744073709551610]
	paddq	xmm3, xmm7
	movdqa	xmm9, xmmword ptr [rip + .LCPI0_12] # xmm9 = [6,6]
	movdqa	xmm8, xmm9
	psubq	xmm8, xmm1
	por	xmm8, xmm3
	pshufd	xmm3, xmm8, 245                 # xmm3 = xmm8[1,1,3,3]
	pcmpgtd	xmm3, xmm6
	movdqa	xmm13, xmmword ptr [rsp - 48]   # 16-byte Reload
	pand	xmm3, xmm13
	pxor	xmm3, xmm2
	movdqa	xmm2, xmm15
	paddq	xmm2, xmm7
	psubq	xmm9, xmm15
	por	xmm9, xmm2
	pshufd	xmm2, xmm5, 245                 # xmm2 = xmm5[1,1,3,3]
	pcmpgtd	xmm2, xmm6
	pand	xmm2, xmm14
	pshufd	xmm5, xmm9, 245                 # xmm5 = xmm9[1,1,3,3]
	pcmpgtd	xmm5, xmm6
	pand	xmm5, xmm13
	pxor	xmm5, xmm2
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_2] # xmm6 = [7,7]
	pcmpeqd	xmm1, xmm6
	pshufd	xmm2, xmm1, 177                 # xmm2 = xmm1[1,0,3,2]
	movdqa	xmm8, xmmword ptr [rsp - 64]    # 16-byte Reload
	pand	xmm1, xmm8
	pand	xmm1, xmm2
	pxor	xmm1, xmm3
	pxor	xmm1, xmm4
	pcmpeqd	xmm15, xmm6
	pshufd	xmm2, xmm15, 177                # xmm2 = xmm15[1,0,3,2]
	pand	xmm15, xmm8
	pand	xmm15, xmm2
	pxor	xmm15, xmm5
	pxor	xmm15, xmm12
	movdqa	xmm2, xmm1
	psllq	xmm2, xmmword ptr [rsp - 96]    # 16-byte Folded Reload
	movdqa	xmm3, xmm1
	psllq	xmm3, xmm10
	movsd	xmm2, xmm3                      # xmm2 = xmm3[0],xmm2[1]
	xorpd	xmm2, xmm0
	movdqa	xmm3, xmm15
	psllq	xmm3, xmmword ptr [rsp - 112]   # 16-byte Folded Reload
	movdqa	xmm0, xmm15
	psllq	xmm0, xmmword ptr [rsp - 80]    # 16-byte Folded Reload
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_13] # xmm4 = [64,64]
	psubq	xmm4, xmm10
	movdqa	xmm5, xmm1
	psrlq	xmm5, xmm4
	pshufd	xmm4, xmm4, 238                 # xmm4 = xmm4[2,3,2,3]
	psrlq	xmm1, xmm4
	movsd	xmm1, xmm5                      # xmm1 = xmm5[0],xmm1[1]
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
	pshufd	xmm1, xmm11, 238                # xmm1 = xmm11[2,3,2,3]
	pxor	xmm1, xmm11
	movq	rax, xmm1
	pshufd	xmm1, xmm0, 238                 # xmm1 = xmm0[2,3,2,3]
	pxor	xmm1, xmm0
	movq	rcx, xmm1
	lea	rdx, [4*r14]
	sar	rdx, 63
	mov	rsi, r9
	shl	rsi, 61
	and	rsi, rdx
	mov	r11, qword ptr [rsp + 80]       # 8-byte Reload
	and	r11, rdx
	lea	rdx, [r14 + r14]
	sar	rdx, 63
	mov	r8, r9
	shl	r8, 62
	and	r8, rdx
	xor	r8, rsi
	mov	rsi, r9
	shr	rsi, 2
	and	rsi, rdx
	xor	rsi, r11
	sar	r14, 63
	mov	rdx, r9
	shl	rdx, 63
	and	rdx, r14
	xor	rdx, r8
	xor	rdx, rcx
	shr	r9
	and	r9, r14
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
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
