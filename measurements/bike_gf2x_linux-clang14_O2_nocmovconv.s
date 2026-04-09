	.text
	.intel_syntax noprefix
	.file	"gf2x_mul_base_portable.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4                               # -- Begin function gf2x_mul_base_port
.LCPI0_0:
	.quad	7                               # 0x7
	.quad	7                               # 0x7
.LCPI0_1:
	.quad	-1                              # 0xffffffffffffffff
	.quad	-2                              # 0xfffffffffffffffe
.LCPI0_2:
	.quad	-4                              # 0xfffffffffffffffc
	.quad	-3                              # 0xfffffffffffffffd
.LCPI0_3:
	.quad	-2                              # 0xfffffffffffffffe
	.quad	-1                              # 0xffffffffffffffff
.LCPI0_4:
	.quad	-6                              # 0xfffffffffffffffa
	.quad	-5                              # 0xfffffffffffffffb
.LCPI0_5:
	.quad	1                               # 0x1
	.quad	2                               # 0x2
.LCPI0_6:
	.quad	4                               # 0x4
	.quad	3                               # 0x3
.LCPI0_7:
	.quad	2                               # 0x2
	.quad	1                               # 0x1
.LCPI0_8:
	.quad	6                               # 0x6
	.quad	5                               # 0x5
.LCPI0_9:
	.quad	6                               # 0x6
	.quad	12                              # 0xc
.LCPI0_10:
	.quad	3                               # 0x3
	.quad	3                               # 0x3
.LCPI0_11:
	.quad	1                               # 0x1
	.quad	1                               # 0x1
.LCPI0_12:
	.quad	-2                              # 0xfffffffffffffffe
	.quad	-2                              # 0xfffffffffffffffe
.LCPI0_13:
	.quad	2                               # 0x2
	.quad	2                               # 0x2
.LCPI0_14:
	.quad	-3                              # 0xfffffffffffffffd
	.quad	-3                              # 0xfffffffffffffffd
.LCPI0_15:
	.quad	-4                              # 0xfffffffffffffffc
	.quad	-4                              # 0xfffffffffffffffc
.LCPI0_16:
	.quad	4                               # 0x4
	.quad	4                               # 0x4
.LCPI0_17:
	.quad	-5                              # 0xfffffffffffffffb
	.quad	-5                              # 0xfffffffffffffffb
.LCPI0_18:
	.quad	5                               # 0x5
	.quad	5                               # 0x5
.LCPI0_19:
	.quad	-6                              # 0xfffffffffffffffa
	.quad	-6                              # 0xfffffffffffffffa
.LCPI0_20:
	.quad	6                               # 0x6
	.quad	6                               # 0x6
.LCPI0_21:
	.quad	-7                              # 0xfffffffffffffff9
	.quad	-7                              # 0xfffffffffffffff9
.LCPI0_22:
	.quad	64                              # 0x40
	.quad	64                              # 0x40
.LCPI0_23:
	.quad	61                              # 0x3d
	.quad	61                              # 0x3d
.LCPI0_24:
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
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	qword ptr [rsp - 120], rdi      # 8-byte Spill
	mov	r10, qword ptr [rsi]
	mov	r9, qword ptr [rdx]
	movabs	r11, 2305843009213693951
	and	r11, r9
	lea	rdx, [r11 + r11]
	movq	xmm1, rdx
	xor	rdx, r11
	lea	r15, [4*r11]
	movq	xmm12, r15
	xor	r15, r11
	lea	r14, [rdx + rdx]
	movq	xmm13, r14
	xor	r14, r11
	mov	rax, r10
	shr	rax, 3
	movq	xmm8, r10
	mov	qword ptr [rsp - 128], rax      # 8-byte Spill
	movq	xmm0, rax
	movdqa	xmm6, xmm8
	punpcklqdq	xmm6, xmm0              # xmm6 = xmm6[0],xmm0[0]
	pand	xmm6, xmmword ptr [rip + .LCPI0_0]
	pshufd	xmm0, xmm6, 238                 # xmm0 = xmm6[2,3,2,3]
	movq	rax, xmm0
	lea	rcx, [rax - 3]
	mov	r12d, 3
	sub	r12, rax
	or	r12, rcx
	shr	r12, 63
	add	r12, -1
	lea	rcx, [rax - 4]
	mov	ebx, 4
	sub	rbx, rax
	or	rbx, rcx
	shr	rbx, 63
	add	rbx, -1
	lea	rsi, [rax - 5]
	mov	ecx, 5
	sub	rcx, rax
	or	rcx, rsi
	lea	r13, [rax - 6]
	mov	esi, 6
	sub	rsi, rax
	or	rsi, r13
	mov	r13, r11
	movq	xmm9, r11
	mov	rbp, r11
	shr	rbp, 59
	mov	r8, r9
	shl	r8, 5
	and	r8, rbx
                                        # kill: def $ebx killed $ebx killed $rbx
	and	ebx, ebp
	shr	r13, 60
	movdqa	xmm2, xmmword ptr [rip + .LCPI0_1] # xmm2 = [18446744073709551615,18446744073709551614]
	paddq	xmm2, xmm0
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_5] # xmm7 = [1,2]
	psubq	xmm7, xmm0
	por	xmm7, xmm2
	psrlq	xmm7, 63
	pcmpeqd	xmm14, xmm14
	paddq	xmm7, xmm14
	pshufd	xmm2, xmm7, 238                 # xmm2 = xmm7[2,3,2,3]
	movd	r11d, xmm2
	and	r11d, r13d
	mov	edi, r13d
	and	edi, r12d
	xor	edi, ebx
	shr	rcx, 63
	add	rcx, -1
	shr	rsi, 63
	add	rsi, -1
	mov	ebx, ebp
	and	ebx, ecx
	xor	edi, ebx
	mov	rbx, rdx
	shr	rbx, 60
	movq	xmm10, rdx
	lea	rbp, [8*rdx]
	shl	rdx, 4
	and	rdx, rsi
                                        # kill: def $esi killed $esi killed $rsi
	and	esi, ebx
	xor	edi, esi
	add	rax, -7
	shr	rax, 63
	add	rax, -1
	mov	esi, ebx
	and	esi, eax
	xor	edi, esi
	xor	r11d, edi
	and	rbp, r12
	xor	r8, rbp
	movq	xmm0, r15
	shl	r15, 3
	and	r15, rcx
	xor	r15, r8
	xor	rdx, r15
	movq	rcx, xmm6
	add	rcx, -7
	shr	rcx, 63
	add	rcx, -1
	and	rcx, r14
	xor	rdx, rcx
	lea	rcx, [8*r14]
	and	rcx, rax
	pshufd	xmm6, xmm6, 68                  # xmm6 = xmm6[0,1,0,1]
	movdqa	xmm2, xmmword ptr [rip + .LCPI0_2] # xmm2 = [18446744073709551612,18446744073709551613]
	paddq	xmm2, xmm6
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_3] # xmm5 = [18446744073709551614,18446744073709551615]
	paddq	xmm5, xmm6
	movdqa	xmm3, xmmword ptr [rip + .LCPI0_4] # xmm3 = [18446744073709551610,18446744073709551611]
	paddq	xmm3, xmm6
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_6] # xmm4 = [4,3]
	psubq	xmm4, xmm6
	por	xmm4, xmm2
	movdqa	xmm2, xmmword ptr [rip + .LCPI0_7] # xmm2 = [2,1]
	psubq	xmm2, xmm6
	por	xmm2, xmm5
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_8] # xmm5 = [6,5]
	psubq	xmm5, xmm6
	por	xmm5, xmm3
	psrlq	xmm4, 63
	psrlq	xmm2, 63
	psrlq	xmm5, 63
	paddq	xmm5, xmm14
	paddq	xmm2, xmm14
	paddq	xmm4, xmm14
	movq	xmm3, r9
	pshufd	xmm6, xmm3, 68                  # xmm6 = xmm3[0,1,0,1]
	psllq	xmm3, 3
	psllq	xmm6, 4
	movsd	xmm6, xmm3                      # xmm6 = xmm3[0],xmm6[1]
	punpcklqdq	xmm13, xmm0             # xmm13 = xmm13[0],xmm0[0]
	pand	xmm13, xmm5
	punpcklqdq	xmm1, xmm9              # xmm1 = xmm1[0],xmm9[0]
	pand	xmm1, xmm2
	pxor	xmm1, xmm13
	punpcklqdq	xmm12, xmm10            # xmm12 = xmm12[0],xmm10[0]
	pand	xmm12, xmm4
	andpd	xmm6, xmm7
	xorpd	xmm6, xmm12
	xorpd	xmm6, xmm1
	pshufd	xmm1, xmm6, 238                 # xmm1 = xmm6[2,3,2,3]
	pxor	xmm1, xmm6
	xor	rcx, rdx
	movq	rax, xmm1
	xor	rcx, rax
	movd	xmm13, r11d
	movq	xmm1, rcx
	pshufd	xmm2, xmm8, 68                  # xmm2 = xmm8[0,1,0,1]
	movdqa	xmmword ptr [rsp], xmm2         # 16-byte Spill
	pshufd	xmm2, xmm9, 68                  # xmm2 = xmm9[0,1,0,1]
	movdqa	xmm3, xmm2
	psllq	xmm3, 1
	movdqa	xmmword ptr [rsp - 80], xmm3    # 16-byte Spill
	pshufd	xmm3, xmm10, 68                 # xmm3 = xmm10[0,1,0,1]
	movdqa	xmmword ptr [rsp - 64], xmm2    # 16-byte Spill
	psllq	xmm2, 2
	movdqa	xmmword ptr [rsp - 112], xmm2   # 16-byte Spill
	pshufd	xmm0, xmm0, 68                  # xmm0 = xmm0[0,1,0,1]
	movdqa	xmmword ptr [rsp - 16], xmm0    # 16-byte Spill
	movdqa	xmmword ptr [rsp - 96], xmm3    # 16-byte Spill
	psllq	xmm3, 1
	movdqa	xmmword ptr [rsp - 32], xmm3    # 16-byte Spill
	movq	xmm2, r14
	pshufd	xmm0, xmm2, 68                  # xmm0 = xmm2[0,1,0,1]
	movdqa	xmmword ptr [rsp - 48], xmm0    # 16-byte Spill
	movdqa	xmm12, xmmword ptr [rip + .LCPI0_9] # xmm12 = [6,12]
	mov	esi, 10
	movdqa	xmm8, xmmword ptr [rsp - 32]    # 16-byte Reload
	movdqa	xmm15, xmmword ptr [rsp - 48]   # 16-byte Reload
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movdqa	xmm0, xmmword ptr [rsp]         # 16-byte Reload
	movdqa	xmm3, xmm0
	psrlq	xmm3, xmm12
	movdqa	xmm11, xmm12
	pshufd	xmm4, xmm12, 238                # xmm4 = xmm12[2,3,2,3]
	movdqa	xmmword ptr [rsp + 32], xmm4    # 16-byte Spill
	movdqa	xmm2, xmm0
	psrlq	xmm2, xmm4
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_10] # xmm4 = [3,3]
	paddq	xmm11, xmm4
	movdqa	xmm6, xmm4
	movsd	xmm2, xmm3                      # xmm2 = xmm3[0],xmm2[1]
	movdqa	xmm7, xmm0
	psrlq	xmm7, xmm11
	movapd	xmm3, xmmword ptr [rip + .LCPI0_0] # xmm3 = [7,7]
	andpd	xmm2, xmm3
	pshufd	xmm3, xmm11, 238                # xmm3 = xmm11[2,3,2,3]
	movdqa	xmmword ptr [rsp + 16], xmm3    # 16-byte Spill
	movapd	xmm3, xmm2
	paddq	xmm3, xmm14
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_11] # xmm4 = [1,1]
	psubq	xmm4, xmm2
	por	xmm4, xmm3
	psrlq	xmm4, 63
	paddq	xmm4, xmm14
	pand	xmm4, xmmword ptr [rsp - 64]    # 16-byte Folded Reload
	movdqa	xmm3, xmm2
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_12] # xmm5 = [18446744073709551614,18446744073709551614]
	paddq	xmm3, xmm5
	movdqa	xmm10, xmmword ptr [rip + .LCPI0_13] # xmm10 = [2,2]
	psubq	xmm10, xmm2
	por	xmm10, xmm3
	psrlq	xmm10, 63
	paddq	xmm10, xmm14
	pand	xmm10, xmmword ptr [rsp - 80]   # 16-byte Folded Reload
	pxor	xmm10, xmm4
	movdqa	xmm4, xmm2
	movdqa	xmm3, xmmword ptr [rip + .LCPI0_14] # xmm3 = [18446744073709551613,18446744073709551613]
	paddq	xmm4, xmm3
	movdqa	xmm3, xmm6
	psubq	xmm3, xmm2
	por	xmm3, xmm4
	psrlq	xmm3, 63
	paddq	xmm3, xmm14
	pand	xmm3, xmmword ptr [rsp - 96]    # 16-byte Folded Reload
	movdqa	xmm4, xmm2
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_15] # xmm5 = [18446744073709551612,18446744073709551612]
	paddq	xmm4, xmm5
	movdqa	xmm9, xmmword ptr [rip + .LCPI0_16] # xmm9 = [4,4]
	psubq	xmm9, xmm2
	por	xmm9, xmm4
	psrlq	xmm9, 63
	paddq	xmm9, xmm14
	pand	xmm9, xmmword ptr [rsp - 112]   # 16-byte Folded Reload
	pxor	xmm9, xmm3
	pxor	xmm9, xmm10
	movdqa	xmm4, xmm2
	movdqa	xmm3, xmmword ptr [rip + .LCPI0_17] # xmm3 = [18446744073709551611,18446744073709551611]
	paddq	xmm4, xmm3
	movdqa	xmm3, xmmword ptr [rip + .LCPI0_18] # xmm3 = [5,5]
	psubq	xmm3, xmm2
	por	xmm3, xmm4
	psrlq	xmm3, 63
	paddq	xmm3, xmm14
	movdqa	xmm10, xmmword ptr [rsp - 16]   # 16-byte Reload
	pand	xmm3, xmm10
	movdqa	xmm6, xmm2
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_19] # xmm4 = [18446744073709551610,18446744073709551610]
	paddq	xmm6, xmm4
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_20] # xmm4 = [6,6]
	psubq	xmm4, xmm2
	por	xmm4, xmm6
	psrlq	xmm4, 63
	paddq	xmm4, xmm14
	pand	xmm4, xmm8
	pxor	xmm4, xmm3
	movdqa	xmm3, xmmword ptr [rip + .LCPI0_21] # xmm3 = [18446744073709551609,18446744073709551609]
	paddq	xmm2, xmm3
	psrlq	xmm2, 63
	paddq	xmm2, xmm14
	pand	xmm2, xmm15
	pxor	xmm2, xmm4
	pxor	xmm2, xmm9
	movdqa	xmm9, xmm2
	movdqa	xmm3, xmm2
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_22] # xmm6 = [64,64]
	psubq	xmm6, xmm12
	movdqa	xmm5, xmm2
	psrlq	xmm5, xmm6
	pshufd	xmm6, xmm6, 238                 # xmm6 = xmm6[2,3,2,3]
	psrlq	xmm2, xmm6
	movsd	xmm2, xmm5                      # xmm2 = xmm5[0],xmm2[1]
	xorpd	xmm2, xmm13
	movdqa	xmm13, xmm0
	movdqa	xmm4, xmmword ptr [rsp + 16]    # 16-byte Reload
	psrlq	xmm13, xmm4
	movsd	xmm13, xmm7                     # xmm13 = xmm7[0],xmm13[1]
	andpd	xmm13, xmmword ptr [rip + .LCPI0_0]
	movapd	xmm5, xmm13
	paddq	xmm5, xmm14
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_11] # xmm6 = [1,1]
	psubq	xmm6, xmm13
	por	xmm6, xmm5
	psrlq	xmm6, 63
	paddq	xmm6, xmm14
	pand	xmm6, xmmword ptr [rsp - 64]    # 16-byte Folded Reload
	movdqa	xmm5, xmm13
	paddq	xmm5, xmmword ptr [rip + .LCPI0_12]
	movdqa	xmm0, xmmword ptr [rip + .LCPI0_13] # xmm0 = [2,2]
	psubq	xmm0, xmm13
	por	xmm0, xmm5
	psrlq	xmm0, 63
	paddq	xmm0, xmm14
	pand	xmm0, xmmword ptr [rsp - 80]    # 16-byte Folded Reload
	pxor	xmm0, xmm6
	movdqa	xmm5, xmm13
	paddq	xmm5, xmmword ptr [rip + .LCPI0_14]
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_10] # xmm6 = [3,3]
	psubq	xmm6, xmm13
	por	xmm6, xmm5
	psrlq	xmm6, 63
	paddq	xmm6, xmm14
	pand	xmm6, xmmword ptr [rsp - 96]    # 16-byte Folded Reload
	movdqa	xmm5, xmm13
	paddq	xmm5, xmmword ptr [rip + .LCPI0_15]
	movdqa	xmm7, xmmword ptr [rip + .LCPI0_16] # xmm7 = [4,4]
	psubq	xmm7, xmm13
	por	xmm7, xmm5
	psrlq	xmm7, 63
	paddq	xmm7, xmm14
	pand	xmm7, xmmword ptr [rsp - 112]   # 16-byte Folded Reload
	pxor	xmm7, xmm6
	pxor	xmm7, xmm0
	movdqa	xmm0, xmm13
	paddq	xmm0, xmmword ptr [rip + .LCPI0_17]
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_18] # xmm5 = [5,5]
	psubq	xmm5, xmm13
	por	xmm5, xmm0
	movdqa	xmm0, xmm13
	paddq	xmm0, xmmword ptr [rip + .LCPI0_19]
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_20] # xmm6 = [6,6]
	psubq	xmm6, xmm13
	por	xmm6, xmm0
	psrlq	xmm5, 63
	paddq	xmm5, xmm14
	pand	xmm5, xmm10
	psrlq	xmm6, 63
	paddq	xmm6, xmm14
	pand	xmm6, xmm8
	pxor	xmm6, xmm5
	paddq	xmm13, xmmword ptr [rip + .LCPI0_21]
	psrlq	xmm13, 63
	paddq	xmm13, xmm14
	pand	xmm13, xmm15
	pxor	xmm13, xmm6
	pxor	xmm13, xmm7
	psllq	xmm3, xmmword ptr [rsp + 32]    # 16-byte Folded Reload
	psllq	xmm9, xmm12
	movsd	xmm3, xmm9                      # xmm3 = xmm9[0],xmm3[1]
	xorpd	xmm3, xmm1
	movdqa	xmm0, xmm13
	psllq	xmm0, xmm11
	movdqa	xmm1, xmm13
	psllq	xmm1, xmm4
	movsd	xmm1, xmm0                      # xmm1 = xmm0[0],xmm1[1]
	movdqa	xmm0, xmmword ptr [rip + .LCPI0_23] # xmm0 = [61,61]
	psubq	xmm0, xmm12
	movdqa	xmm4, xmm13
	psrlq	xmm4, xmm0
	xorpd	xmm1, xmm3
	pshufd	xmm0, xmm0, 238                 # xmm0 = xmm0[2,3,2,3]
	psrlq	xmm13, xmm0
	movsd	xmm13, xmm4                     # xmm13 = xmm4[0],xmm13[1]
	xorpd	xmm13, xmm2
	paddq	xmm12, xmmword ptr [rip + .LCPI0_24]
	add	rsi, -2
	jne	.LBB0_1
# %bb.2:
	pshufd	xmm0, xmm1, 238                 # xmm0 = xmm1[2,3,2,3]
	pxor	xmm0, xmm1
	movq	rcx, xmm0
	pshufd	xmm0, xmm13, 238                # xmm0 = xmm13[2,3,2,3]
	pxor	xmm0, xmm13
	movq	rax, xmm0
	mov	rdx, r9
	shr	rdx, 61
	and	edx, 1
	neg	rdx
	mov	rsi, r10
	shl	rsi, 61
	and	rsi, rdx
	mov	rbx, qword ptr [rsp - 128]      # 8-byte Reload
	and	rbx, rdx
	mov	rdx, r9
	shr	rdx, 62
	and	edx, 1
	neg	rdx
	mov	rdi, r10
	shl	rdi, 62
	and	rdi, rdx
	xor	rdi, rsi
	mov	rsi, r10
	shr	rsi, 2
	and	rsi, rdx
	xor	rsi, rbx
	sar	r9, 63
	mov	rdx, r10
	shl	rdx, 63
	and	rdx, r9
	xor	rdx, rdi
	xor	rdx, rcx
	shr	r10
	and	r10, r9
	xor	r10, rsi
	xor	r10, rax
	mov	rax, qword ptr [rsp - 120]      # 8-byte Reload
	mov	qword ptr [rax], rdx
	mov	qword ptr [rax + 8], r10
	add	rsp, 56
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
	mov	r14, rsi
	mov	r15, rdi
	xor	ebx, ebx
	.p2align	4, 0x90
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	lea	rdx, [r14 + rbx]
	mov	rdi, r15
	mov	rsi, rdx
	call	gf2x_mul_base_port
	add	rbx, 8
	add	r15, 16
	cmp	rbx, 1544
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
	.ident	"Debian clang version 14.0.6"
	.section	".note.GNU-stack","",@progbits
	.addrsig
