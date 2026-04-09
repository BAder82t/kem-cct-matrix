	.text
	.intel_syntax noprefix
	.file	"pk_gen.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_pk_gen
.LCPI0_0:
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	1                               # 0x1
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
.LCPI0_1:
	.quad	2                               # 0x2
	.quad	2                               # 0x2
.LCPI0_2:
	.quad	4                               # 0x4
	.quad	4                               # 0x4
.LCPI0_3:
	.short	4095                            # 0xfff
	.short	4095                            # 0xfff
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_4:
	.quad	-9223372034707292160            # 0x8000000080000000
	.quad	-9223372034707292160            # 0x8000000080000000
.LCPI0_5:
	.quad	-9223372034707292148            # 0x800000008000000c
	.quad	-9223372034707292148            # 0x800000008000000c
	.text
	.globl	PQCLEAN_MCELIECE348864_CLEAN_pk_gen
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_pk_gen,@function
PQCLEAN_MCELIECE348864_CLEAN_pk_gen:    # @PQCLEAN_MCELIECE348864_CLEAN_pk_gen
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
	sub	rsp, 381816
	.cfi_def_cfa_offset 381872
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	r14, rcx
	mov	r15, rdx
	mov	r12, rsi
	mov	r13, rdi
	mov	word ptr [rsp + 224], 1
	xor	ebx, ebx
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lea	rdi, [r12 + rbx]
	call	PQCLEAN_MCELIECE348864_CLEAN_load_gf@PLT
	mov	word ptr [rsp + rbx + 96], ax
	add	rbx, 2
	cmp	rbx, 128
	jne	.LBB0_1
# %bb.2:
	movdqa	xmm0, xmmword ptr [rip + .LCPI0_0] # xmm0 = [0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0]
	mov	eax, 2
	pxor	xmm1, xmm1
	movdqa	xmm2, xmmword ptr [rip + .LCPI0_2] # xmm2 = [4,4]
	.p2align	4, 0x90
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movq	xmm3, qword ptr [r15 + 4*rax]   # xmm3 = mem[0],zero
	punpckldq	xmm3, xmm1              # xmm3 = xmm3[0],xmm1[0],xmm3[1],xmm1[1]
	psllq	xmm3, 31
	paddq	xmm3, xmm0
	movq	xmm4, qword ptr [r15 + 4*rax - 8] # xmm4 = mem[0],zero
	punpckldq	xmm4, xmm1              # xmm4 = xmm4[0],xmm1[0],xmm4[1],xmm1[1]
	psllq	xmm4, 31
	por	xmm4, xmm0
	paddq	xmm3, xmmword ptr [rip + .LCPI0_1]
	movdqa	xmmword ptr [rsp + 8*rax + 14176], xmm4
	movdqa	xmmword ptr [rsp + 8*rax + 14192], xmm3
	paddq	xmm0, xmm2
	add	rax, 4
	cmp	rax, 4098
	jne	.LBB0_3
# %bb.4:
	mov	eax, 2048
	jmp	.LBB0_5
	.p2align	4, 0x90
.LBB0_20:                               #   in Loop: Header=BB0_5 Depth=1
	mov	rcx, rax
	shr	rcx
	cmp	rax, 1
	mov	rax, rcx
	jbe	.LBB0_21
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
                                        #     Child Loop BB0_11 Depth 2
                                        #       Child Loop BB0_14 Depth 3
                                        #         Child Loop BB0_16 Depth 4
	lea	rcx, [8*rax]
	lea	rdx, [rsp + 8*rax]
	add	rdx, 14192
	mov	rsi, -32768
	xor	edi, edi
	jmp	.LBB0_6
	.p2align	4, 0x90
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=2
	inc	rdi
	add	rsi, 8
	mov	r8, rcx
	add	r8, rsi
	je	.LBB0_9
.LBB0_6:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	test	rdi, rax
	jne	.LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	mov	r8, qword ptr [rdx + rsi + 32768]
	mov	r9, qword ptr [rsp + rsi + 46960]
	mov	r10, r8
	sub	r10, r9
	mov	r11, r9
	xor	r11, r8
	sar	r10, 63
	and	r10, r11
	xor	r9, r10
	mov	qword ptr [rsp + rsi + 46960], r9
	xor	r10, r8
	mov	qword ptr [rdx + rsi + 32768], r10
	jmp	.LBB0_8
	.p2align	4, 0x90
.LBB0_9:                                #   in Loop: Header=BB0_5 Depth=1
	cmp	rax, 2047
	ja	.LBB0_20
# %bb.10:                               #   in Loop: Header=BB0_5 Depth=1
	mov	ecx, 2048
	xor	edx, edx
	jmp	.LBB0_11
	.p2align	4, 0x90
.LBB0_19:                               #   in Loop: Header=BB0_11 Depth=2
	shr	rcx
	cmp	rcx, rax
	jbe	.LBB0_20
.LBB0_11:                               #   Parent Loop BB0_5 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_14 Depth 3
                                        #         Child Loop BB0_16 Depth 4
	mov	esi, 4096
	sub	rsi, rcx
	cmp	rdx, rsi
	jge	.LBB0_19
# %bb.12:                               #   in Loop: Header=BB0_11 Depth=2
	cmp	rcx, rax
	ja	.LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_11 Depth=2
	mov	rdx, rsi
	jmp	.LBB0_19
	.p2align	4, 0x90
.LBB0_17:                               #   in Loop: Header=BB0_14 Depth=3
	mov	qword ptr [rdi + 8*rax], r8
.LBB0_18:                               #   in Loop: Header=BB0_14 Depth=3
	inc	rdx
	cmp	rdx, rsi
	jge	.LBB0_19
.LBB0_14:                               #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_11 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_16 Depth 4
	test	rdx, rax
	jne	.LBB0_18
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=3
	lea	rdi, [rsp + 8*rdx]
	add	rdi, 14192
	mov	r8, qword ptr [rdi + 8*rax]
	mov	r9, rcx
	.p2align	4, 0x90
.LBB0_16:                               #   Parent Loop BB0_5 Depth=1
                                        #     Parent Loop BB0_11 Depth=2
                                        #       Parent Loop BB0_14 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	mov	r10, qword ptr [rdi + 8*r9]
	mov	r11, r10
	sub	r11, r8
	mov	rbx, r10
	xor	rbx, r8
	sar	r11, 63
	and	r11, rbx
	xor	r8, r11
	xor	r11, r10
	mov	qword ptr [rdi + 8*r9], r11
	shr	r9
	cmp	r9, rax
	ja	.LBB0_16
	jmp	.LBB0_17
.LBB0_21:
	mov	ebx, 1
	mov	r15, qword ptr [rsp + 14192]
	.p2align	4, 0x90
.LBB0_22:                               # =>This Inner Loop Header: Depth=1
	mov	rdi, r15
	shr	rdi, 31
	mov	r15, qword ptr [rsp + 8*rbx + 14192]
	mov	rsi, r15
	shr	rsi, 31
	call	PQCLEAN_MCELIECE348864_CLEAN_crypto_uint64_equal_mask@PLT
	mov	ecx, -1
	test	rax, rax
	jne	.LBB0_63
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=1
	inc	rbx
	cmp	rbx, 4096
	jne	.LBB0_22
# %bb.24:
	xor	eax, eax
	movdqa	xmm0, xmmword ptr [rip + .LCPI0_3] # xmm0 = [4095,4095,u,u,u,u,u,u]
	.p2align	4, 0x90
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	pshufd	xmm1, xmmword ptr [rsp + 8*rax + 14192], 232 # xmm1 = mem[0,2,2,3]
	pshuflw	xmm1, xmm1, 232                 # xmm1 = xmm1[0,2,2,3,4,5,6,7]
	pshufd	xmm2, xmmword ptr [rsp + 8*rax + 14208], 232 # xmm2 = mem[0,2,2,3]
	pshuflw	xmm2, xmm2, 232                 # xmm2 = xmm2[0,2,2,3,4,5,6,7]
	pand	xmm1, xmm0
	pand	xmm2, xmm0
	movd	dword ptr [r14 + 2*rax], xmm1
	movd	dword ptr [r14 + 2*rax + 4], xmm2
	pshufd	xmm1, xmmword ptr [rsp + 8*rax + 14224], 232 # xmm1 = mem[0,2,2,3]
	pshufd	xmm2, xmmword ptr [rsp + 8*rax + 14240], 232 # xmm2 = mem[0,2,2,3]
	pshuflw	xmm1, xmm1, 232                 # xmm1 = xmm1[0,2,2,3,4,5,6,7]
	pshuflw	xmm2, xmm2, 232                 # xmm2 = xmm2[0,2,2,3,4,5,6,7]
	pand	xmm1, xmm0
	pand	xmm2, xmm0
	movd	dword ptr [r14 + 2*rax + 8], xmm1
	movd	dword ptr [r14 + 2*rax + 12], xmm2
	add	rax, 8
	cmp	rax, 4096
	jne	.LBB0_25
# %bb.26:
	xor	ebx, ebx
	.p2align	4, 0x90
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	movzx	edi, word ptr [r14 + 2*rbx]
	call	PQCLEAN_MCELIECE348864_CLEAN_bitrev@PLT
	mov	word ptr [rsp + 2*rbx + 7216], ax
	inc	rbx
	cmp	rbx, 3488
	jne	.LBB0_27
# %bb.28:
	mov	qword ptr [rsp + 40], r13       # 8-byte Spill
	lea	rdi, [rsp + 240]
	lea	rsi, [rsp + 96]
	lea	rdx, [rsp + 7216]
	call	PQCLEAN_MCELIECE348864_CLEAN_root@PLT
	xor	ebx, ebx
	.p2align	4, 0x90
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	movzx	edi, word ptr [rsp + 2*rbx + 240]
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_inv@PLT
	mov	word ptr [rsp + 2*rbx + 240], ax
	inc	rbx
	cmp	rbx, 3488
	jne	.LBB0_29
# %bb.30:
	lea	rbx, [rsp + 46960]
	xor	r14d, r14d
	mov	edx, 334848
	mov	rdi, rbx
	xor	esi, esi
	call	memset@PLT
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_0] # xmm4 = [0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0]
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_4] # xmm5 = [9223372039002259456,9223372039002259456]
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_5] # xmm6 = [9223372039002259468,9223372039002259468]
	.p2align	4, 0x90
.LBB0_31:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_32 Depth 2
                                        #       Child Loop BB0_33 Depth 3
                                        #     Child Loop BB0_40 Depth 2
	mov	qword ptr [rsp + 8], r14        # 8-byte Spill
	mov	qword ptr [rsp + 16], rbx       # 8-byte Spill
	mov	r13, rbx
	xor	eax, eax
	movdqa	xmm3, xmmword ptr [rip + .LCPI0_1] # xmm3 = [2,2]
	jmp	.LBB0_32
	.p2align	4, 0x90
.LBB0_38:                               #   in Loop: Header=BB0_32 Depth=2
	mov	rcx, qword ptr [rsp + 24]       # 8-byte Reload
	lea	rax, [rcx + 8]
	mov	r13, qword ptr [rsp + 32]       # 8-byte Reload
	inc	r13
	cmp	rcx, 3480
	jae	.LBB0_39
.LBB0_32:                               #   Parent Loop BB0_31 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_33 Depth 3
	movzx	edi, word ptr [rsp + 2*rax + 254]
	movzx	r8d, word ptr [rsp + 2*rax + 252]
	movzx	r9d, word ptr [rsp + 2*rax + 250]
	movzx	r10d, word ptr [rsp + 2*rax + 248]
	movzx	r11d, word ptr [rsp + 2*rax + 246]
	movzx	ebp, word ptr [rsp + 2*rax + 244]
	movzx	r15d, word ptr [rsp + 2*rax + 242]
	mov	qword ptr [rsp + 24], rax       # 8-byte Spill
	movzx	r12d, word ptr [rsp + 2*rax + 240]
	mov	qword ptr [rsp + 32], r13       # 8-byte Spill
	xor	eax, eax
	movdqa	xmm0, xmm4
	jmp	.LBB0_33
	.p2align	4, 0x90
.LBB0_37:                               #   in Loop: Header=BB0_33 Depth=3
	add	rax, 2
	paddq	xmm0, xmm3
	add	r13, 872
	cmp	rax, 12
	je	.LBB0_38
.LBB0_33:                               #   Parent Loop BB0_31 Depth=1
                                        #     Parent Loop BB0_32 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movdqa	xmm1, xmm0
	pxor	xmm1, xmm5
	movdqa	xmm2, xmm6
	pcmpgtd	xmm2, xmm1
	pshufd	xmm1, xmm1, 245                 # xmm1 = xmm1[1,1,3,3]
	pcmpeqd	xmm1, xmm5
	pand	xmm1, xmm2
	movd	ecx, xmm1
	test	cl, 1
	je	.LBB0_35
# %bb.34:                               #   in Loop: Header=BB0_33 Depth=3
	mov	ebx, edi
	mov	ecx, eax
	shr	ebx, cl
	mov	r14d, r9d
	shr	r14d, cl
	xor	ecx, ecx
	bt	r8d, eax
	setb	cl
	and	ebx, 1
	lea	ebx, [rcx + 2*rbx]
	and	r14d, 1
	add	r14d, r14d
	mov	edx, r11d
	mov	ecx, eax
	shr	edx, cl
	xor	ecx, ecx
	bt	r10d, eax
	setb	cl
	lea	ebx, [r14 + 4*rbx]
	or	ebx, ecx
	and	edx, 1
	add	edx, edx
	mov	r14d, r15d
	mov	ecx, eax
	shr	r14d, cl
	xor	ecx, ecx
	bt	ebp, eax
	setb	cl
	lea	edx, [rdx + 4*rbx]
	or	edx, ecx
	and	r14d, 1
	add	r14d, r14d
	xor	ecx, ecx
	bt	r12d, eax
	setb	cl
	lea	edx, [r14 + 4*rdx]
	or	edx, ecx
	mov	byte ptr [r13], dl
.LBB0_35:                               #   in Loop: Header=BB0_33 Depth=3
	pextrw	ecx, xmm1, 4
	test	cl, 1
	je	.LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_33 Depth=3
	lea	ecx, [rax + 1]
	mov	edx, edi
	shr	edx, cl
	mov	ebx, r9d
	shr	ebx, cl
	movzx	ecx, cl
	xor	r14d, r14d
	bt	r8d, ecx
	setb	r14b
	and	edx, 1
	lea	edx, [r14 + 2*rdx]
	and	ebx, 1
	add	ebx, ebx
	mov	r14d, r11d
	shr	r14d, cl
	xor	esi, esi
	bt	r10d, ecx
	setb	sil
	lea	edx, [rbx + 4*rdx]
	or	edx, esi
	and	r14d, 1
	add	r14d, r14d
	mov	esi, r15d
	shr	esi, cl
	xor	ebx, ebx
	bt	ebp, ecx
	setb	bl
	lea	edx, [r14 + 4*rdx]
	or	edx, ebx
	and	esi, 1
	add	esi, esi
	xor	ebx, ebx
	bt	r12d, ecx
	setb	bl
	lea	ecx, [rsi + 4*rdx]
	or	ecx, ebx
	mov	byte ptr [r13 + 436], cl
	jmp	.LBB0_37
	.p2align	4, 0x90
.LBB0_39:                               #   in Loop: Header=BB0_31 Depth=1
	xor	r15d, r15d
	.p2align	4, 0x90
.LBB0_40:                               #   Parent Loop BB0_31 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movzx	edi, word ptr [rsp + 2*r15 + 240]
	movzx	esi, word ptr [rsp + 2*r15 + 7216]
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_mul@PLT
	mov	word ptr [rsp + 2*r15 + 240], ax
	inc	r15
	cmp	r15, 3488
	jne	.LBB0_40
# %bb.41:                               #   in Loop: Header=BB0_31 Depth=1
	mov	r14, qword ptr [rsp + 8]        # 8-byte Reload
	inc	r14
	mov	rbx, qword ptr [rsp + 16]       # 8-byte Reload
	add	rbx, 5232
	cmp	r14, 64
	movdqa	xmm4, xmmword ptr [rip + .LCPI0_0] # xmm4 = [0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0]
	movdqa	xmm5, xmmword ptr [rip + .LCPI0_4] # xmm5 = [9223372039002259456,9223372039002259456]
	movdqa	xmm6, xmmword ptr [rip + .LCPI0_5] # xmm6 = [9223372039002259468,9223372039002259468]
	jne	.LBB0_31
# %bb.42:
	lea	rax, [rsp + 47396]
	mov	rcx, -1
	mov	r15d, 871
	mov	r13d, 436
	lea	rbx, [rsp + 46961]
	xor	r10d, r10d
.LBB0_43:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_44 Depth 2
                                        #       Child Loop BB0_47 Depth 3
                                        #       Child Loop BB0_52 Depth 3
                                        #         Child Loop BB0_57 Depth 4
	imul	rdx, r10, 3488
	lea	rsi, [8*r10]
	mov	qword ptr [rsp + 8], rsi        # 8-byte Spill
	lea	rsi, [rsp + rdx]
	add	rsi, 46960
	mov	qword ptr [rsp + 80], rsi       # 8-byte Spill
	add	rdx, rax
	mov	qword ptr [rsp + 88], rdx       # 8-byte Spill
	mov	qword ptr [rsp + 48], rbx       # 8-byte Spill
	mov	qword ptr [rsp + 56], r13       # 8-byte Spill
	mov	qword ptr [rsp + 64], r15       # 8-byte Spill
	mov	qword ptr [rsp + 72], rcx       # 8-byte Spill
	mov	rdi, rcx
	xor	ecx, ecx
	jmp	.LBB0_44
	.p2align	4, 0x90
.LBB0_59:                               #   in Loop: Header=BB0_44 Depth=2
	inc	rcx
	mov	rdi, qword ptr [rsp + 32]       # 8-byte Reload
	inc	rdi
	add	r15, 436
	mov	r13, qword ptr [rsp + 24]       # 8-byte Reload
	add	r13, 436
	add	rbx, 436
	cmp	rcx, 8
	je	.LBB0_60
.LBB0_44:                               #   Parent Loop BB0_43 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_47 Depth 3
                                        #       Child Loop BB0_52 Depth 3
                                        #         Child Loop BB0_57 Depth 4
	mov	rax, qword ptr [rsp + 8]        # 8-byte Reload
	lea	rbp, [rcx + rax]
	cmp	rbp, 767
	mov	qword ptr [rsp + 32], rdi       # 8-byte Spill
	mov	qword ptr [rsp + 24], r13       # 8-byte Spill
	jae	.LBB0_49
# %bb.45:                               #   in Loop: Header=BB0_44 Depth=2
	imul	rdx, rbp, 436
	mov	eax, 1
	shl	eax, cl
	lea	r9, [rsp + rdx]
	add	r9, 46960
	lea	rdx, [r9 + r10]
	lea	rsi, [rsp + 46960]
	jmp	.LBB0_47
	.p2align	4, 0x90
.LBB0_46:                               #   in Loop: Header=BB0_47 Depth=3
	inc	rdi
	add	rsi, 436
	cmp	rdi, 765
	ja	.LBB0_49
.LBB0_47:                               #   Parent Loop BB0_43 Depth=1
                                        #     Parent Loop BB0_44 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movzx	r8d, byte ptr [rsi + r13]
	xor	r8b, byte ptr [rdx]
	movzx	r8d, r8b
	test	eax, r8d
	je	.LBB0_46
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=3
	movups	xmm0, xmmword ptr [rsi + r15 - 435]
	movups	xmm1, xmmword ptr [rsi + r15 - 419]
	movups	xmm2, xmmword ptr [r9]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 16]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9], xmm2
	movups	xmmword ptr [r9 + 16], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 403]
	movups	xmm1, xmmword ptr [rsi + r15 - 387]
	movups	xmm2, xmmword ptr [r9 + 32]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 48]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 32], xmm2
	movups	xmmword ptr [r9 + 48], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 371]
	movups	xmm1, xmmword ptr [rsi + r15 - 355]
	movups	xmm2, xmmword ptr [r9 + 64]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 80]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 64], xmm2
	movups	xmmword ptr [r9 + 80], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 339]
	movups	xmm1, xmmword ptr [rsi + r15 - 323]
	movups	xmm2, xmmword ptr [r9 + 96]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 112]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 96], xmm2
	movups	xmmword ptr [r9 + 112], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 307]
	movups	xmm1, xmmword ptr [rsi + r15 - 291]
	movups	xmm2, xmmword ptr [r9 + 128]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 144]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 128], xmm2
	movups	xmmword ptr [r9 + 144], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 275]
	movups	xmm1, xmmword ptr [rsi + r15 - 259]
	movups	xmm2, xmmword ptr [r9 + 160]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 176]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 160], xmm2
	movups	xmmword ptr [r9 + 176], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 243]
	movups	xmm1, xmmword ptr [rsi + r15 - 227]
	movups	xmm2, xmmword ptr [r9 + 192]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 208]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 192], xmm2
	movups	xmmword ptr [r9 + 208], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 211]
	movups	xmm1, xmmword ptr [rsi + r15 - 195]
	movups	xmm2, xmmword ptr [r9 + 224]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 240]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 224], xmm2
	movups	xmmword ptr [r9 + 240], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 179]
	movups	xmm1, xmmword ptr [rsi + r15 - 163]
	movups	xmm2, xmmword ptr [r9 + 256]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 272]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 256], xmm2
	movups	xmmword ptr [r9 + 272], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 147]
	movups	xmm1, xmmword ptr [rsi + r15 - 131]
	movups	xmm2, xmmword ptr [r9 + 288]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 304]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 288], xmm2
	movups	xmmword ptr [r9 + 304], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 115]
	movups	xmm1, xmmword ptr [rsi + r15 - 99]
	movups	xmm2, xmmword ptr [r9 + 320]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 336]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 320], xmm2
	movups	xmmword ptr [r9 + 336], xmm0
	movups	xmm0, xmmword ptr [rsi + r15 - 83]
	movups	xmm1, xmmword ptr [rsi + r15 - 67]
	movups	xmm2, xmmword ptr [r9 + 352]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [r9 + 368]
	xorps	xmm0, xmm1
	movups	xmmword ptr [r9 + 352], xmm2
	movups	xmmword ptr [r9 + 368], xmm0
	movdqu	xmm0, xmmword ptr [rsi + r15 - 51]
	movdqu	xmm1, xmmword ptr [rsi + r15 - 35]
	movdqu	xmm2, xmmword ptr [r9 + 384]
	pxor	xmm2, xmm0
	movdqu	xmm0, xmmword ptr [r9 + 400]
	pxor	xmm0, xmm1
	movdqu	xmmword ptr [r9 + 384], xmm2
	movdqu	xmmword ptr [r9 + 400], xmm0
	mov	r8, qword ptr [rsi + r15 - 19]
	xor	qword ptr [r9 + 416], r8
	mov	r8, qword ptr [rsi + r15 - 11]
	xor	qword ptr [r9 + 424], r8
	movzx	r8d, byte ptr [rsi + r15 - 3]
	xor	byte ptr [r9 + 432], r8b
	movzx	r8d, byte ptr [rsi + r15 - 2]
	xor	byte ptr [r9 + 433], r8b
	movzx	r8d, byte ptr [rsi + r15 - 1]
	xor	byte ptr [r9 + 434], r8b
	movzx	r8d, byte ptr [rsi + r15]
	xor	byte ptr [r9 + 435], r8b
	jmp	.LBB0_46
	.p2align	4, 0x90
.LBB0_49:                               #   in Loop: Header=BB0_44 Depth=2
	imul	r12, rbp, 436
	lea	rax, [rsp + r12]
	add	rax, 46960
	mov	r14, r10
	mov	qword ptr [rsp + 16], rax       # 8-byte Spill
	movzx	eax, byte ptr [r10 + rax]
	xor	edi, edi
	bt	eax, ecx
	setb	dil
	mov	r13, rcx
	call	PQCLEAN_MCELIECE348864_CLEAN_crypto_uint64_zero_mask@PLT
	test	rax, rax
	jne	.LBB0_50
# %bb.51:                               #   in Loop: Header=BB0_44 Depth=2
	imul	rdx, r13, 436
	mov	rax, qword ptr [rsp + 80]       # 8-byte Reload
	lea	rsi, [rax + rdx]
	add	rdx, qword ptr [rsp + 88]       # 8-byte Folded Reload
	mov	eax, 1
	mov	ecx, r13d
	shl	eax, cl
	lea	rcx, [rsp + 46960]
	cmp	rcx, rdx
	setb	dl
	lea	rcx, [rsp + 381808]
	cmp	rsi, rcx
	setb	r11b
	and	r11b, dl
	lea	rdx, [rsp + r12]
	add	rdx, 46976
	lea	rsi, [rsp + 46961]
	xor	edi, edi
	mov	r10, r14
	mov	rcx, r13
	mov	r14, qword ptr [rsp + 16]       # 8-byte Reload
	jmp	.LBB0_52
	.p2align	4, 0x90
.LBB0_58:                               #   in Loop: Header=BB0_52 Depth=3
	inc	rdi
	add	rsi, 436
	cmp	rdi, 768
	je	.LBB0_59
.LBB0_52:                               #   Parent Loop BB0_43 Depth=1
                                        #     Parent Loop BB0_44 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_57 Depth 4
	cmp	rdi, rbp
	je	.LBB0_58
# %bb.53:                               #   in Loop: Header=BB0_52 Depth=3
	imul	r8, rdi, 436
	lea	r9, [rsp + r8]
	add	r9, 46960
	movzx	r9d, byte ptr [r10 + r9]
	test	eax, r9d
	je	.LBB0_58
# %bb.54:                               #   in Loop: Header=BB0_52 Depth=3
	test	r11b, r11b
	je	.LBB0_56
# %bb.55:                               #   in Loop: Header=BB0_52 Depth=3
	xor	r8d, r8d
	jmp	.LBB0_57
.LBB0_56:                               #   in Loop: Header=BB0_52 Depth=3
	movups	xmm0, xmmword ptr [r14]
	movups	xmm1, xmmword ptr [rdx]
	movups	xmm2, xmmword ptr [rsp + r8 + 46960]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 46976]
	xorps	xmm0, xmm1
	movups	xmm1, xmmword ptr [rsp + r8 + 46992]
	movdqu	xmm3, xmmword ptr [rsp + r8 + 47008]
	movups	xmmword ptr [rsp + r8 + 46960], xmm2
	movups	xmmword ptr [rsp + r8 + 46976], xmm0
	movups	xmm0, xmmword ptr [rdx + 16]
	xorps	xmm0, xmm1
	movdqu	xmm1, xmmword ptr [rdx + 32]
	pxor	xmm1, xmm3
	movups	xmmword ptr [rsp + r8 + 46992], xmm0
	movdqu	xmmword ptr [rsp + r8 + 47008], xmm1
	movups	xmm0, xmmword ptr [rdx + 48]
	movups	xmm1, xmmword ptr [rdx + 64]
	movups	xmm2, xmmword ptr [rsp + r8 + 47024]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47040]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47024], xmm2
	movups	xmmword ptr [rsp + r8 + 47040], xmm0
	movups	xmm0, xmmword ptr [rdx + 80]
	movups	xmm1, xmmword ptr [rdx + 96]
	movups	xmm2, xmmword ptr [rsp + r8 + 47056]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47072]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47056], xmm2
	movups	xmmword ptr [rsp + r8 + 47072], xmm0
	movups	xmm0, xmmword ptr [rdx + 112]
	movups	xmm1, xmmword ptr [rdx + 128]
	movups	xmm2, xmmword ptr [rsp + r8 + 47088]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47104]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47088], xmm2
	movups	xmmword ptr [rsp + r8 + 47104], xmm0
	movups	xmm0, xmmword ptr [rdx + 144]
	movups	xmm1, xmmword ptr [rdx + 160]
	movups	xmm2, xmmword ptr [rsp + r8 + 47120]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47136]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47120], xmm2
	movups	xmmword ptr [rsp + r8 + 47136], xmm0
	movups	xmm0, xmmword ptr [rdx + 176]
	movups	xmm1, xmmword ptr [rdx + 192]
	movups	xmm2, xmmword ptr [rsp + r8 + 47152]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47168]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47152], xmm2
	movups	xmmword ptr [rsp + r8 + 47168], xmm0
	movups	xmm0, xmmword ptr [rdx + 208]
	movups	xmm1, xmmword ptr [rdx + 224]
	movups	xmm2, xmmword ptr [rsp + r8 + 47184]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47200]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47184], xmm2
	movups	xmmword ptr [rsp + r8 + 47200], xmm0
	movups	xmm0, xmmword ptr [rdx + 240]
	movups	xmm1, xmmword ptr [rdx + 256]
	movups	xmm2, xmmword ptr [rsp + r8 + 47216]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47232]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47216], xmm2
	movups	xmmword ptr [rsp + r8 + 47232], xmm0
	movups	xmm0, xmmword ptr [rdx + 272]
	movups	xmm1, xmmword ptr [rdx + 288]
	movups	xmm2, xmmword ptr [rsp + r8 + 47248]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47264]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47248], xmm2
	movups	xmmword ptr [rsp + r8 + 47264], xmm0
	movups	xmm0, xmmword ptr [rdx + 304]
	movups	xmm1, xmmword ptr [rdx + 320]
	movups	xmm2, xmmword ptr [rsp + r8 + 47280]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47296]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47280], xmm2
	movups	xmmword ptr [rsp + r8 + 47296], xmm0
	movups	xmm0, xmmword ptr [rdx + 336]
	movups	xmm1, xmmword ptr [rdx + 352]
	movups	xmm2, xmmword ptr [rsp + r8 + 47312]
	xorps	xmm2, xmm0
	movups	xmm0, xmmword ptr [rsp + r8 + 47328]
	xorps	xmm0, xmm1
	movups	xmmword ptr [rsp + r8 + 47312], xmm2
	movups	xmmword ptr [rsp + r8 + 47328], xmm0
	movdqu	xmm0, xmmword ptr [rdx + 368]
	movdqu	xmm1, xmmword ptr [rdx + 384]
	movdqu	xmm2, xmmword ptr [rsp + r8 + 47344]
	pxor	xmm2, xmm0
	movdqu	xmm0, xmmword ptr [rsp + r8 + 47360]
	pxor	xmm0, xmm1
	movdqu	xmmword ptr [rsp + r8 + 47344], xmm2
	movdqu	xmmword ptr [rsp + r8 + 47360], xmm0
	mov	r9, qword ptr [rdx + 400]
	xor	qword ptr [rsp + r8 + 47376], r9
	mov	r9, qword ptr [rdx + 408]
	xor	qword ptr [rsp + r8 + 47384], r9
	mov	r8d, 432
	.p2align	4, 0x90
.LBB0_57:                               #   Parent Loop BB0_43 Depth=1
                                        #     Parent Loop BB0_44 Depth=2
                                        #       Parent Loop BB0_52 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movzx	r9d, byte ptr [rbx + r8 - 1]
	xor	byte ptr [rsi + r8 - 1], r9b
	movzx	r9d, byte ptr [rbx + r8]
	xor	byte ptr [rsi + r8], r9b
	add	r8, 2
	cmp	r8, 436
	jne	.LBB0_57
	jmp	.LBB0_58
	.p2align	4, 0x90
.LBB0_60:                               #   in Loop: Header=BB0_43 Depth=1
	inc	r10
	mov	rcx, qword ptr [rsp + 72]       # 8-byte Reload
	add	rcx, 8
	mov	r15, qword ptr [rsp + 64]       # 8-byte Reload
	add	r15, 3488
	mov	r13, qword ptr [rsp + 56]       # 8-byte Reload
	add	r13, 3489
	mov	rbx, qword ptr [rsp + 48]       # 8-byte Reload
	add	rbx, 3488
	cmp	r10, 96
	lea	rax, [rsp + 47396]
	jne	.LBB0_43
# %bb.61:
	mov	ebx, 680
	lea	r14, [rsp + 47056]
	mov	r12, qword ptr [rsp + 40]       # 8-byte Reload
	.p2align	4, 0x90
.LBB0_62:                               # =>This Inner Loop Header: Depth=1
	lea	r15, [r12 + rbx]
	lea	rdi, [r12 + rbx]
	add	rdi, -680
	mov	edx, 340
	mov	rsi, r14
	call	memcpy@PLT
	lea	rdi, [r12 + rbx]
	add	rdi, -340
	lea	rsi, [r14 + 436]
	mov	edx, 340
	call	memcpy@PLT
	lea	rsi, [r14 + 872]
	mov	edx, 340
	mov	rdi, r15
	call	memcpy@PLT
	add	rbx, 1020
	add	r14, 1308
	xor	ecx, ecx
	cmp	rbx, 261800
	jne	.LBB0_62
	jmp	.LBB0_63
.LBB0_50:
	mov	ecx, -1
.LBB0_63:
	mov	eax, ecx
	add	rsp, 381816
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
	.size	PQCLEAN_MCELIECE348864_CLEAN_pk_gen, .Lfunc_end0-PQCLEAN_MCELIECE348864_CLEAN_pk_gen
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
