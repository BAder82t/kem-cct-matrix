	.text
	.intel_syntax noprefix
	.file	"gf.c"
	.globl	PQCLEAN_MCELIECE348864_CLEAN_gf_iszero # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_gf_iszero
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_gf_iszero,@function
PQCLEAN_MCELIECE348864_CLEAN_gf_iszero: # @PQCLEAN_MCELIECE348864_CLEAN_gf_iszero
	.cfi_startproc
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	lea	eax, [rdi - 1]
	shr	eax, 19
                                        # kill: def $ax killed $ax killed $eax
	ret
.Lfunc_end0:
	.size	PQCLEAN_MCELIECE348864_CLEAN_gf_iszero, .Lfunc_end0-PQCLEAN_MCELIECE348864_CLEAN_gf_iszero
	.cfi_endproc
                                        # -- End function
	.globl	PQCLEAN_MCELIECE348864_CLEAN_gf_add # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_gf_add
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_gf_add,@function
PQCLEAN_MCELIECE348864_CLEAN_gf_add:    # @PQCLEAN_MCELIECE348864_CLEAN_gf_add
	.cfi_startproc
# %bb.0:
	mov	eax, edi
	xor	eax, esi
                                        # kill: def $ax killed $ax killed $eax
	ret
.Lfunc_end1:
	.size	PQCLEAN_MCELIECE348864_CLEAN_gf_add, .Lfunc_end1-PQCLEAN_MCELIECE348864_CLEAN_gf_add
	.cfi_endproc
                                        # -- End function
	.globl	PQCLEAN_MCELIECE348864_CLEAN_gf_mul # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_gf_mul
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_gf_mul,@function
PQCLEAN_MCELIECE348864_CLEAN_gf_mul:    # @PQCLEAN_MCELIECE348864_CLEAN_gf_mul
	.cfi_startproc
# %bb.0:
	xor	eax, eax
	test	sil, 1
	cmovne	eax, edi
	mov	ecx, esi
	and	ecx, 2
	imul	ecx, edi
	xor	ecx, eax
	mov	eax, esi
	and	eax, 4
	imul	eax, edi
	mov	edx, esi
	and	edx, 8
	imul	edx, edi
	xor	edx, eax
	xor	edx, ecx
	mov	eax, esi
	and	eax, 16
	imul	eax, edi
	mov	ecx, esi
	and	ecx, 32
	imul	ecx, edi
	xor	ecx, eax
	mov	eax, esi
	and	eax, 64
	imul	eax, edi
	xor	eax, ecx
	xor	eax, edx
	mov	ecx, esi
	and	ecx, 128
	imul	ecx, edi
	mov	edx, esi
	and	edx, 256
	imul	edx, edi
	xor	edx, ecx
	mov	ecx, esi
	and	ecx, 512
	imul	ecx, edi
	xor	ecx, edx
	mov	edx, esi
	and	edx, 1024
	imul	edx, edi
	xor	edx, ecx
	xor	edx, eax
	and	esi, 2048
	imul	esi, edi
	xor	edx, esi
	mov	eax, edx
	and	eax, 8372224
	mov	ecx, eax
	shr	ecx, 9
	shr	eax, 12
	xor	eax, ecx
	xor	eax, edx
	mov	ecx, eax
	and	ecx, 12288
	mov	edx, ecx
	shr	edx, 9
	shr	ecx, 12
	or	ecx, edx
	and	eax, 4095
	xor	eax, ecx
                                        # kill: def $ax killed $ax killed $eax
	ret
.Lfunc_end2:
	.size	PQCLEAN_MCELIECE348864_CLEAN_gf_mul, .Lfunc_end2-PQCLEAN_MCELIECE348864_CLEAN_gf_mul
	.cfi_endproc
                                        # -- End function
	.globl	PQCLEAN_MCELIECE348864_CLEAN_gf_inv # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_gf_inv
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_gf_inv,@function
PQCLEAN_MCELIECE348864_CLEAN_gf_inv:    # @PQCLEAN_MCELIECE348864_CLEAN_gf_inv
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
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
	.cfi_offset rbp, -16
	mov	r11d, edi
	mov	eax, edi
	shl	eax, 8
	or	eax, edi
	and	eax, 16711935
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 252645135
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 858993459
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	edx, ecx
	and	edx, 1431655765
	and	ecx, 5586944
	mov	eax, ecx
	shr	eax, 9
	or	eax, edx
	shr	ecx, 12
	mov	edx, eax
	and	edx, 12288
	mov	esi, edx
	shr	esi, 9
	xor	esi, ecx
	shr	edx, 12
	or	edx, esi
	and	eax, 4085
	xor	eax, edx
	test	r11b, 1
	mov	ecx, 0
	cmovne	ecx, eax
	mov	esi, edi
	and	esi, 2
	mov	dword ptr [rsp - 4], esi        # 4-byte Spill
	mov	edx, eax
	imul	edx, esi
	xor	edx, ecx
	mov	esi, edi
	and	esi, 4
	mov	dword ptr [rsp - 8], esi        # 4-byte Spill
	mov	ecx, eax
	imul	ecx, esi
	and	edi, 8
	mov	dword ptr [rsp - 12], edi       # 4-byte Spill
	mov	esi, eax
	imul	esi, edi
	xor	esi, ecx
	xor	esi, edx
	mov	edx, r11d
	and	edx, 16
	mov	dword ptr [rsp - 16], edx       # 4-byte Spill
	mov	ecx, eax
	imul	ecx, edx
	mov	edi, r11d
	and	edi, 32
	mov	dword ptr [rsp - 20], edi       # 4-byte Spill
	mov	edx, eax
	imul	edx, edi
	xor	edx, ecx
	mov	edi, r11d
	and	edi, 64
	mov	dword ptr [rsp - 24], edi       # 4-byte Spill
	mov	ecx, eax
	imul	ecx, edi
	xor	ecx, edx
	xor	ecx, esi
	mov	esi, r11d
	and	esi, 128
	mov	dword ptr [rsp - 28], esi       # 4-byte Spill
	mov	edx, eax
	imul	edx, esi
	mov	edi, r11d
	and	edi, 256
	mov	dword ptr [rsp - 32], edi       # 4-byte Spill
	mov	esi, eax
	imul	esi, edi
	xor	esi, edx
	mov	edi, r11d
	and	edi, 512
	mov	dword ptr [rsp - 36], edi       # 4-byte Spill
	mov	edx, eax
	imul	edx, edi
	xor	edx, esi
	mov	edi, r11d
	and	edi, 1024
	mov	dword ptr [rsp - 40], edi       # 4-byte Spill
	mov	esi, eax
	imul	esi, edi
	xor	esi, edx
	xor	esi, ecx
	mov	ecx, r11d
	and	ecx, 2048
	mov	dword ptr [rsp - 44], ecx       # 4-byte Spill
	imul	eax, ecx
	xor	eax, esi
	mov	r12d, eax
	and	r12d, 8372224
	mov	ecx, r12d
	shr	ecx, 9
	shr	r12d, 12
	xor	r12d, ecx
	xor	r12d, eax
	mov	eax, r12d
	and	eax, 12288
	mov	ecx, eax
	shr	ecx, 9
	shr	eax, 12
	or	eax, ecx
	mov	r14d, r12d
	and	r14d, 4095
	xor	r14d, eax
	mov	eax, r14d
	shl	eax, 8
	or	eax, r14d
	and	eax, 983295
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 986895
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 3355443
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	eax, ecx
	and	eax, 5592405
	and	ecx, 5586944
	mov	edx, ecx
	shr	edx, 9
	or	edx, eax
	shr	ecx, 12
	mov	eax, edx
	and	eax, 12288
	mov	esi, eax
	shr	esi, 9
	xor	esi, ecx
	shr	eax, 12
	or	eax, esi
	and	edx, 4085
	xor	edx, eax
	mov	eax, edx
	shl	eax, 8
	or	eax, edx
	and	eax, 16711935
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 252645135
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 858993459
	lea	edx, [rax + rax]
	or	edx, eax
	mov	eax, edx
	and	eax, 1431655765
	and	edx, 5586944
	mov	esi, edx
	shr	esi, 9
	or	esi, eax
	shr	edx, 12
	mov	eax, esi
	and	eax, 12288
	mov	ecx, eax
	shr	ecx, 9
	xor	ecx, edx
	shr	eax, 12
	or	eax, ecx
	and	esi, 4085
	xor	esi, eax
	test	r14b, 1
	mov	eax, 0
	cmovne	eax, esi
	mov	ecx, r14d
	and	ecx, 2
	mov	dword ptr [rsp - 48], ecx       # 4-byte Spill
	mov	edx, esi
	imul	edx, ecx
	xor	edx, eax
	mov	ecx, r12d
	and	ecx, 4
	mov	dword ptr [rsp - 52], ecx       # 4-byte Spill
	mov	eax, esi
	imul	eax, ecx
	mov	r13d, r14d
	and	r13d, 8
	mov	ecx, esi
	imul	ecx, r13d
	xor	ecx, eax
	xor	ecx, edx
	mov	edx, r14d
	and	edx, 16
	mov	dword ptr [rsp - 56], edx       # 4-byte Spill
	mov	eax, esi
	imul	eax, edx
	mov	r15d, r12d
	and	r15d, 32
	mov	edx, esi
	imul	edx, r15d
	xor	edx, eax
	mov	r10d, r12d
	and	r10d, 64
	mov	eax, esi
	imul	eax, r10d
	xor	eax, edx
	xor	eax, ecx
	mov	ecx, r12d
	and	ecx, 128
	mov	dword ptr [rsp - 60], ecx       # 4-byte Spill
	mov	edx, esi
	imul	edx, ecx
	mov	ebp, r12d
	and	ebp, 256
	mov	ecx, esi
	imul	ecx, ebp
	xor	ecx, edx
	mov	ebx, r12d
	and	ebx, 512
	mov	edx, esi
	imul	edx, ebx
	xor	edx, ecx
	mov	r9d, r12d
	and	r9d, 1024
	mov	ecx, esi
	imul	ecx, r9d
	xor	ecx, edx
	xor	ecx, eax
	and	r12d, 2048
	imul	esi, r12d
	xor	esi, ecx
	mov	edi, esi
	and	edi, 8372224
	mov	eax, edi
	shr	eax, 9
	shr	edi, 12
	xor	edi, eax
	xor	edi, esi
	mov	eax, edi
	and	eax, 12288
	mov	ecx, eax
	shr	ecx, 9
	shr	eax, 12
	or	eax, ecx
	mov	r8d, edi
	and	r8d, 4095
	xor	r8d, eax
	mov	eax, r8d
	shl	eax, 8
	or	eax, r8d
	and	eax, 983295
	mov	esi, eax
	shl	esi, 4
	or	esi, eax
	and	esi, 986895
	lea	ecx, [4*rsi]
	or	ecx, esi
	and	ecx, 3355443
	lea	eax, [rcx + rcx]
	or	eax, ecx
	mov	ecx, eax
	and	ecx, 5592405
	and	eax, 5586944
	mov	esi, eax
	shr	esi, 9
	or	esi, ecx
	shr	eax, 12
	mov	ecx, esi
	and	ecx, 12288
	mov	edx, ecx
	shr	edx, 9
	xor	edx, eax
	shr	ecx, 12
	or	ecx, edx
	and	esi, 4085
	xor	esi, ecx
	mov	eax, esi
	shl	eax, 8
	or	eax, esi
	and	eax, 16711935
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 252645135
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 858993459
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	eax, ecx
	and	eax, 1431655765
	and	ecx, 5586944
	mov	edx, ecx
	shr	edx, 9
	or	edx, eax
	shr	ecx, 12
	mov	eax, edx
	and	eax, 12288
	mov	esi, eax
	shr	esi, 9
	xor	esi, ecx
	shr	eax, 12
	or	eax, esi
	and	edx, 4085
	xor	edx, eax
	mov	eax, edx
	shl	eax, 8
	or	eax, edx
	and	eax, 16711935
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 252645135
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 858993459
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	eax, ecx
	and	eax, 1431655765
	and	ecx, 5586944
	mov	edx, ecx
	shr	edx, 9
	or	edx, eax
	shr	ecx, 12
	mov	eax, edx
	and	eax, 12288
	mov	esi, eax
	shr	esi, 9
	xor	esi, ecx
	shr	eax, 12
	or	eax, esi
	and	edx, 4085
	xor	edx, eax
	mov	eax, edx
	shl	eax, 8
	or	eax, edx
	and	eax, 16711935
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 252645135
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 858993459
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	edx, ecx
	and	edx, 1431655765
	and	ecx, 5586944
	mov	eax, ecx
	shr	eax, 9
	or	eax, edx
	shr	ecx, 12
	mov	edx, eax
	and	edx, 12288
	mov	esi, edx
	shr	esi, 9
	xor	esi, ecx
	shr	edx, 12
	or	edx, esi
	and	eax, 4085
	xor	eax, edx
	test	r8b, 1
	mov	ecx, 0
	cmovne	ecx, eax
	mov	edx, r8d
	and	edx, 2
	imul	edx, eax
	xor	edx, ecx
	mov	ecx, edi
	and	ecx, 4
	imul	ecx, eax
	mov	esi, r8d
	and	esi, 8
	imul	esi, eax
	xor	esi, ecx
	xor	esi, edx
	and	r8d, 16
	imul	r8d, eax
	mov	edx, edi
	and	edx, 32
	imul	edx, eax
	xor	edx, r8d
	mov	ecx, edi
	and	ecx, 64
	imul	ecx, eax
	xor	ecx, edx
	xor	ecx, esi
	mov	edx, edi
	and	edx, 128
	imul	edx, eax
	mov	esi, edi
	and	esi, 256
	imul	esi, eax
	xor	esi, edx
	mov	edx, edi
	and	edx, 512
	imul	edx, eax
	xor	edx, esi
	mov	esi, edi
	and	esi, 1024
	imul	esi, eax
	xor	esi, edx
	xor	esi, ecx
	and	edi, 2048
	imul	edi, eax
	xor	edi, esi
	mov	eax, edi
	and	eax, 8372224
	mov	ecx, eax
	shr	ecx, 9
	shr	eax, 12
	xor	eax, ecx
	xor	eax, edi
	mov	ecx, eax
	and	ecx, 12288
	mov	edx, ecx
	shr	edx, 9
	shr	ecx, 12
	or	ecx, edx
	and	eax, 4095
	xor	eax, ecx
	mov	ecx, eax
	shl	ecx, 8
	or	ecx, eax
	and	ecx, 983295
	mov	eax, ecx
	shl	eax, 4
	or	eax, ecx
	and	eax, 986895
	lea	ecx, [4*rax]
	or	ecx, eax
	and	ecx, 3355443
	lea	eax, [rcx + rcx]
	or	eax, ecx
	mov	ecx, eax
	and	ecx, 5592405
	and	eax, 5586944
	mov	edx, eax
	shr	edx, 9
	or	edx, ecx
	shr	eax, 12
	mov	ecx, edx
	and	ecx, 12288
	mov	esi, ecx
	shr	esi, 9
	xor	esi, eax
	shr	ecx, 12
	or	ecx, esi
	and	edx, 4085
	xor	edx, ecx
	mov	eax, edx
	shl	eax, 8
	or	eax, edx
	and	eax, 16711935
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 252645135
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 858993459
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	edx, ecx
	and	edx, 1431655765
	and	ecx, 5586944
	mov	eax, ecx
	shr	eax, 9
	or	eax, edx
	shr	ecx, 12
	mov	edx, eax
	and	edx, 12288
	mov	esi, edx
	shr	esi, 9
	xor	esi, ecx
	shr	edx, 12
	or	edx, esi
	and	eax, 4085
	xor	eax, edx
	test	r14b, 1
	mov	ecx, 0
	cmovne	ecx, eax
	mov	edx, dword ptr [rsp - 48]       # 4-byte Reload
	imul	edx, eax
	xor	edx, ecx
	mov	ecx, dword ptr [rsp - 52]       # 4-byte Reload
	imul	ecx, eax
	imul	r13d, eax
	xor	r13d, ecx
	xor	r13d, edx
	mov	ecx, dword ptr [rsp - 56]       # 4-byte Reload
	imul	ecx, eax
	imul	r15d, eax
	xor	r15d, ecx
	imul	r10d, eax
	xor	r10d, r15d
	xor	r10d, r13d
	mov	ecx, dword ptr [rsp - 60]       # 4-byte Reload
	imul	ecx, eax
	imul	ebp, eax
	xor	ebp, ecx
	imul	ebx, eax
	xor	ebx, ebp
	imul	r9d, eax
	xor	r9d, ebx
	xor	r9d, r10d
	imul	eax, r12d
	xor	eax, r9d
	mov	ecx, eax
	and	ecx, 8372224
	mov	edx, ecx
	shr	edx, 9
	shr	ecx, 12
	xor	ecx, edx
	xor	ecx, eax
	mov	eax, ecx
	and	eax, 12288
	mov	edx, eax
	shr	edx, 9
	shr	eax, 12
	or	eax, edx
	and	ecx, 4095
	xor	ecx, eax
	mov	eax, ecx
	shl	eax, 8
	or	eax, ecx
	and	eax, 983295
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 986895
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 3355443
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	edx, ecx
	and	edx, 5592405
	and	ecx, 5586944
	mov	eax, ecx
	shr	eax, 9
	or	eax, edx
	shr	ecx, 12
	mov	edx, eax
	and	edx, 12288
	mov	esi, edx
	shr	esi, 9
	xor	esi, ecx
	shr	edx, 12
	or	edx, esi
	and	eax, 4085
	xor	eax, edx
	test	r11b, 1
	mov	edx, 0
	cmovne	edx, eax
	mov	ecx, dword ptr [rsp - 4]        # 4-byte Reload
	imul	ecx, eax
	xor	ecx, edx
	mov	edx, ecx
	mov	esi, dword ptr [rsp - 8]        # 4-byte Reload
	imul	esi, eax
	mov	ecx, dword ptr [rsp - 12]       # 4-byte Reload
	imul	ecx, eax
	xor	ecx, esi
	xor	ecx, edx
	mov	esi, dword ptr [rsp - 16]       # 4-byte Reload
	imul	esi, eax
	mov	edx, dword ptr [rsp - 20]       # 4-byte Reload
	imul	edx, eax
	xor	edx, esi
	mov	esi, edx
	mov	edx, dword ptr [rsp - 24]       # 4-byte Reload
	imul	edx, eax
	xor	edx, esi
	xor	edx, ecx
	mov	esi, dword ptr [rsp - 28]       # 4-byte Reload
	imul	esi, eax
	mov	ecx, dword ptr [rsp - 32]       # 4-byte Reload
	imul	ecx, eax
	xor	ecx, esi
	mov	esi, dword ptr [rsp - 36]       # 4-byte Reload
	imul	esi, eax
	xor	esi, ecx
	mov	ecx, dword ptr [rsp - 40]       # 4-byte Reload
	imul	ecx, eax
	xor	ecx, esi
	xor	ecx, edx
	imul	eax, dword ptr [rsp - 44]       # 4-byte Folded Reload
	xor	eax, ecx
	mov	ecx, eax
	and	ecx, 8372224
	mov	edx, ecx
	shr	edx, 9
	shr	ecx, 12
	xor	ecx, edx
	xor	ecx, eax
	mov	eax, ecx
	and	eax, 12288
	mov	edx, eax
	shr	edx, 9
	shr	eax, 12
	or	eax, edx
	and	ecx, 4095
	xor	ecx, eax
	mov	eax, ecx
	shl	eax, 8
	or	eax, ecx
	and	eax, 983295
	mov	ecx, eax
	shl	ecx, 4
	or	ecx, eax
	and	ecx, 986895
	lea	eax, [4*rcx]
	or	eax, ecx
	and	eax, 3355443
	lea	ecx, [rax + rax]
	or	ecx, eax
	mov	edx, ecx
	and	edx, 5592405
	and	ecx, 5586944
	mov	eax, ecx
	shr	eax, 9
	or	eax, edx
	shr	ecx, 12
	mov	edx, eax
	and	edx, 12288
	mov	esi, edx
	shr	esi, 9
	xor	esi, ecx
	shr	edx, 12
	or	edx, esi
	and	eax, 4085
	xor	eax, edx
                                        # kill: def $ax killed $ax killed $eax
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
.Lfunc_end3:
	.size	PQCLEAN_MCELIECE348864_CLEAN_gf_inv, .Lfunc_end3-PQCLEAN_MCELIECE348864_CLEAN_gf_inv
	.cfi_endproc
                                        # -- End function
	.globl	PQCLEAN_MCELIECE348864_CLEAN_gf_frac # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_gf_frac
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_gf_frac,@function
PQCLEAN_MCELIECE348864_CLEAN_gf_frac:   # @PQCLEAN_MCELIECE348864_CLEAN_gf_frac
	.cfi_startproc
# %bb.0:
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset rbx, -16
	mov	ebx, esi
	call	PQCLEAN_MCELIECE348864_CLEAN_gf_inv
	movzx	eax, ax
	xor	ecx, ecx
	test	bl, 1
	cmovne	ecx, eax
	mov	edx, ebx
	and	edx, 2
	imul	edx, eax
	xor	edx, ecx
	mov	ecx, ebx
	and	ecx, 4
	imul	ecx, eax
	mov	esi, ebx
	and	esi, 8
	imul	esi, eax
	xor	esi, ecx
	xor	esi, edx
	mov	ecx, ebx
	and	ecx, 16
	imul	ecx, eax
	mov	edx, ebx
	and	edx, 32
	imul	edx, eax
	xor	edx, ecx
	mov	ecx, ebx
	and	ecx, 64
	imul	ecx, eax
	xor	ecx, edx
	xor	ecx, esi
	mov	edx, ebx
	and	edx, 128
	imul	edx, eax
	mov	esi, ebx
	and	esi, 256
	imul	esi, eax
	xor	esi, edx
	mov	edx, ebx
	and	edx, 512
	imul	edx, eax
	xor	edx, esi
	mov	esi, ebx
	and	esi, 1024
	imul	esi, eax
	xor	esi, edx
	xor	esi, ecx
	and	ebx, 2048
	imul	ebx, eax
	xor	ebx, esi
	mov	eax, ebx
	and	eax, 8372224
	mov	ecx, eax
	shr	ecx, 9
	shr	eax, 12
	xor	eax, ecx
	xor	eax, ebx
	mov	ecx, eax
	and	ecx, 12288
	mov	edx, ecx
	shr	edx, 9
	shr	ecx, 12
	or	ecx, edx
	and	eax, 4095
	xor	eax, ecx
                                        # kill: def $ax killed $ax killed $eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end4:
	.size	PQCLEAN_MCELIECE348864_CLEAN_gf_frac, .Lfunc_end4-PQCLEAN_MCELIECE348864_CLEAN_gf_frac
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function PQCLEAN_MCELIECE348864_CLEAN_GF_mul
.LCPI5_0:
	.short	2                               # 0x2
	.short	2                               # 0x2
	.short	2                               # 0x2
	.short	2                               # 0x2
	.short	2                               # 0x2
	.short	2                               # 0x2
	.short	2                               # 0x2
	.short	2                               # 0x2
.LCPI5_1:
	.short	4                               # 0x4
	.short	4                               # 0x4
	.short	4                               # 0x4
	.short	4                               # 0x4
	.short	4                               # 0x4
	.short	4                               # 0x4
	.short	4                               # 0x4
	.short	4                               # 0x4
.LCPI5_2:
	.short	8                               # 0x8
	.short	8                               # 0x8
	.short	8                               # 0x8
	.short	8                               # 0x8
	.short	8                               # 0x8
	.short	8                               # 0x8
	.short	8                               # 0x8
	.short	8                               # 0x8
.LCPI5_3:
	.short	16                              # 0x10
	.short	16                              # 0x10
	.short	16                              # 0x10
	.short	16                              # 0x10
	.short	16                              # 0x10
	.short	16                              # 0x10
	.short	16                              # 0x10
	.short	16                              # 0x10
.LCPI5_4:
	.short	32                              # 0x20
	.short	32                              # 0x20
	.short	32                              # 0x20
	.short	32                              # 0x20
	.short	32                              # 0x20
	.short	32                              # 0x20
	.short	32                              # 0x20
	.short	32                              # 0x20
.LCPI5_5:
	.short	64                              # 0x40
	.short	64                              # 0x40
	.short	64                              # 0x40
	.short	64                              # 0x40
	.short	64                              # 0x40
	.short	64                              # 0x40
	.short	64                              # 0x40
	.short	64                              # 0x40
.LCPI5_6:
	.short	128                             # 0x80
	.short	128                             # 0x80
	.short	128                             # 0x80
	.short	128                             # 0x80
	.short	128                             # 0x80
	.short	128                             # 0x80
	.short	128                             # 0x80
	.short	128                             # 0x80
.LCPI5_7:
	.short	256                             # 0x100
	.short	256                             # 0x100
	.short	256                             # 0x100
	.short	256                             # 0x100
	.short	256                             # 0x100
	.short	256                             # 0x100
	.short	256                             # 0x100
	.short	256                             # 0x100
.LCPI5_8:
	.short	512                             # 0x200
	.short	512                             # 0x200
	.short	512                             # 0x200
	.short	512                             # 0x200
	.short	512                             # 0x200
	.short	512                             # 0x200
	.short	512                             # 0x200
	.short	512                             # 0x200
.LCPI5_9:
	.short	1024                            # 0x400
	.short	1024                            # 0x400
	.short	1024                            # 0x400
	.short	1024                            # 0x400
	.short	1024                            # 0x400
	.short	1024                            # 0x400
	.short	1024                            # 0x400
	.short	1024                            # 0x400
.LCPI5_10:
	.short	2048                            # 0x800
	.short	2048                            # 0x800
	.short	2048                            # 0x800
	.short	2048                            # 0x800
	.short	2048                            # 0x800
	.short	2048                            # 0x800
	.short	2048                            # 0x800
	.short	2048                            # 0x800
.LCPI5_11:
	.long	8372224                         # 0x7fc000
	.long	8372224                         # 0x7fc000
	.long	8372224                         # 0x7fc000
	.long	8372224                         # 0x7fc000
.LCPI5_12:
	.long	12288                           # 0x3000
	.long	12288                           # 0x3000
	.long	12288                           # 0x3000
	.long	12288                           # 0x3000
.LCPI5_13:
	.long	4095                            # 0xfff
	.long	4095                            # 0xfff
	.long	4095                            # 0xfff
	.long	4095                            # 0xfff
	.text
	.globl	PQCLEAN_MCELIECE348864_CLEAN_GF_mul
	.p2align	4, 0x90
	.type	PQCLEAN_MCELIECE348864_CLEAN_GF_mul,@function
PQCLEAN_MCELIECE348864_CLEAN_GF_mul:    # @PQCLEAN_MCELIECE348864_CLEAN_GF_mul
	.cfi_startproc
# %bb.0:
	sub	rsp, 152
	.cfi_def_cfa_offset 160
	pxor	xmm0, xmm0
	movdqu	xmmword ptr [rsp + 126], xmm0
	movdqa	xmmword ptr [rsp + 112], xmm0
	movdqa	xmmword ptr [rsp + 96], xmm0
	movdqa	xmmword ptr [rsp + 80], xmm0
	movdqa	xmmword ptr [rsp + 64], xmm0
	movdqa	xmmword ptr [rsp + 48], xmm0
	movdqa	xmmword ptr [rsp + 32], xmm0
	movdqa	xmmword ptr [rsp + 16], xmm0
	movdqa	xmmword ptr [rsp], xmm0
	movdqa	xmmword ptr [rsp - 16], xmm0
	movdqa	xmmword ptr [rsp - 32], xmm0
	movdqa	xmmword ptr [rsp - 48], xmm0
	movdqa	xmmword ptr [rsp - 64], xmm0
	movdqa	xmmword ptr [rsp - 80], xmm0
	movdqa	xmmword ptr [rsp - 96], xmm0
	movdqa	xmmword ptr [rsp - 112], xmm0
	lea	rax, [rsp - 112]
	xor	ecx, ecx
	movdqa	xmm8, xmmword ptr [rip + .LCPI5_0] # xmm8 = [2,2,2,2,2,2,2,2]
	movdqa	xmm6, xmmword ptr [rip + .LCPI5_1] # xmm6 = [4,4,4,4,4,4,4,4]
	movdqa	xmm7, xmmword ptr [rip + .LCPI5_2] # xmm7 = [8,8,8,8,8,8,8,8]
	movdqa	xmm11, xmmword ptr [rip + .LCPI5_10] # xmm11 = [2048,2048,2048,2048,2048,2048,2048,2048]
	movdqa	xmm12, xmmword ptr [rip + .LCPI5_11] # xmm12 = [8372224,8372224,8372224,8372224]
	movdqa	xmm13, xmmword ptr [rip + .LCPI5_12] # xmm13 = [12288,12288,12288,12288]
	movdqa	xmm14, xmmword ptr [rip + .LCPI5_13] # xmm14 = [4095,4095,4095,4095]
	.p2align	4, 0x90
.LBB5_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_2 Depth 2
	movzx	r8d, word ptr [rsi + 2*rcx]
	movd	xmm0, r8d
	pshufd	xmm15, xmm0, 0                  # xmm15 = xmm0[0,0,0,0]
	movdqa	xmmword ptr [rsp - 128], xmm15  # 16-byte Spill
	pslld	xmm15, 16
	psrad	xmm15, 16
	packssdw	xmm15, xmm15
	xor	r8d, r8d
	.p2align	4, 0x90
.LBB5_2:                                #   Parent Loop BB5_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movdqu	xmm3, xmmword ptr [rdx + 2*r8]
	movdqa	xmm1, xmm3
	punpcklwd	xmm1, xmm1              # xmm1 = xmm1[0,0,1,1,2,2,3,3]
	pslld	xmm1, 31
	psrad	xmm1, 31
	movdqa	xmm0, xmmword ptr [rsp - 128]   # 16-byte Reload
	pand	xmm1, xmm0
	movdqa	xmm2, xmm3
	punpckhwd	xmm2, xmm2              # xmm2 = xmm2[4,4,5,5,6,6,7,7]
	pslld	xmm2, 31
	psrad	xmm2, 31
	pand	xmm2, xmm0
	movdqa	xmm0, xmm3
	pand	xmm0, xmm8
	movdqa	xmm4, xmm0
	pmulhuw	xmm4, xmm15
	pmullw	xmm0, xmm15
	movdqa	xmm5, xmm0
	punpcklwd	xmm5, xmm4              # xmm5 = xmm5[0],xmm4[0],xmm5[1],xmm4[1],xmm5[2],xmm4[2],xmm5[3],xmm4[3]
	pxor	xmm5, xmm1
	punpckhwd	xmm0, xmm4              # xmm0 = xmm0[4],xmm4[4],xmm0[5],xmm4[5],xmm0[6],xmm4[6],xmm0[7],xmm4[7]
	pxor	xmm0, xmm2
	movdqa	xmm2, xmm3
	pand	xmm2, xmm6
	movdqa	xmm1, xmm2
	pmulhuw	xmm1, xmm15
	pmullw	xmm2, xmm15
	movdqa	xmm9, xmm6
	movdqa	xmm6, xmm2
	punpckhwd	xmm6, xmm1              # xmm6 = xmm6[4],xmm1[4],xmm6[5],xmm1[5],xmm6[6],xmm1[6],xmm6[7],xmm1[7]
	punpcklwd	xmm2, xmm1              # xmm2 = xmm2[0],xmm1[0],xmm2[1],xmm1[1],xmm2[2],xmm1[2],xmm2[3],xmm1[3]
	movdqa	xmm1, xmm3
	pand	xmm1, xmm7
	movdqa	xmm10, xmm7
	movdqa	xmm7, xmm1
	pmulhuw	xmm7, xmm15
	pmullw	xmm1, xmm15
	movdqa	xmm4, xmm1
	punpcklwd	xmm4, xmm7              # xmm4 = xmm4[0],xmm7[0],xmm4[1],xmm7[1],xmm4[2],xmm7[2],xmm4[3],xmm7[3]
	pxor	xmm4, xmm2
	pxor	xmm4, xmm5
	punpckhwd	xmm1, xmm7              # xmm1 = xmm1[4],xmm7[4],xmm1[5],xmm7[5],xmm1[6],xmm7[6],xmm1[7],xmm7[7]
	pxor	xmm1, xmm6
	pxor	xmm1, xmm0
	movdqa	xmm0, xmm3
	pand	xmm0, xmmword ptr [rip + .LCPI5_3]
	movdqa	xmm2, xmm0
	pmulhuw	xmm2, xmm15
	pmullw	xmm0, xmm15
	movdqa	xmm5, xmm0
	punpckhwd	xmm5, xmm2              # xmm5 = xmm5[4],xmm2[4],xmm5[5],xmm2[5],xmm5[6],xmm2[6],xmm5[7],xmm2[7]
	punpcklwd	xmm0, xmm2              # xmm0 = xmm0[0],xmm2[0],xmm0[1],xmm2[1],xmm0[2],xmm2[2],xmm0[3],xmm2[3]
	movdqa	xmm6, xmm3
	pand	xmm6, xmmword ptr [rip + .LCPI5_4]
	movdqa	xmm2, xmm6
	pmulhuw	xmm2, xmm15
	pmullw	xmm6, xmm15
	movdqa	xmm7, xmm6
	punpcklwd	xmm7, xmm2              # xmm7 = xmm7[0],xmm2[0],xmm7[1],xmm2[1],xmm7[2],xmm2[2],xmm7[3],xmm2[3]
	pxor	xmm7, xmm0
	punpckhwd	xmm6, xmm2              # xmm6 = xmm6[4],xmm2[4],xmm6[5],xmm2[5],xmm6[6],xmm2[6],xmm6[7],xmm2[7]
	pxor	xmm6, xmm5
	movdqa	xmm0, xmm3
	pand	xmm0, xmmword ptr [rip + .LCPI5_5]
	movdqa	xmm5, xmm0
	pmulhuw	xmm5, xmm15
	pmullw	xmm0, xmm15
	movdqa	xmm2, xmm0
	punpckhwd	xmm2, xmm5              # xmm2 = xmm2[4],xmm5[4],xmm2[5],xmm5[5],xmm2[6],xmm5[6],xmm2[7],xmm5[7]
	pxor	xmm2, xmm6
	pxor	xmm2, xmm1
	punpcklwd	xmm0, xmm5              # xmm0 = xmm0[0],xmm5[0],xmm0[1],xmm5[1],xmm0[2],xmm5[2],xmm0[3],xmm5[3]
	pxor	xmm0, xmm7
	pxor	xmm0, xmm4
	movdqa	xmm1, xmm3
	pand	xmm1, xmmword ptr [rip + .LCPI5_6]
	movdqa	xmm4, xmm1
	pmulhuw	xmm4, xmm15
	pmullw	xmm1, xmm15
	movdqa	xmm5, xmm1
	punpcklwd	xmm5, xmm4              # xmm5 = xmm5[0],xmm4[0],xmm5[1],xmm4[1],xmm5[2],xmm4[2],xmm5[3],xmm4[3]
	punpckhwd	xmm1, xmm4              # xmm1 = xmm1[4],xmm4[4],xmm1[5],xmm4[5],xmm1[6],xmm4[6],xmm1[7],xmm4[7]
	movdqa	xmm4, xmm3
	pand	xmm4, xmmword ptr [rip + .LCPI5_7]
	movdqa	xmm6, xmm4
	pmulhuw	xmm6, xmm15
	pmullw	xmm4, xmm15
	movdqa	xmm7, xmm4
	punpckhwd	xmm7, xmm6              # xmm7 = xmm7[4],xmm6[4],xmm7[5],xmm6[5],xmm7[6],xmm6[6],xmm7[7],xmm6[7]
	pxor	xmm7, xmm1
	punpcklwd	xmm4, xmm6              # xmm4 = xmm4[0],xmm6[0],xmm4[1],xmm6[1],xmm4[2],xmm6[2],xmm4[3],xmm6[3]
	pxor	xmm4, xmm5
	movdqa	xmm1, xmm3
	pand	xmm1, xmmword ptr [rip + .LCPI5_8]
	movdqa	xmm5, xmm1
	pmulhuw	xmm5, xmm15
	pmullw	xmm1, xmm15
	movdqa	xmm6, xmm1
	punpcklwd	xmm6, xmm5              # xmm6 = xmm6[0],xmm5[0],xmm6[1],xmm5[1],xmm6[2],xmm5[2],xmm6[3],xmm5[3]
	pxor	xmm6, xmm4
	punpckhwd	xmm1, xmm5              # xmm1 = xmm1[4],xmm5[4],xmm1[5],xmm5[5],xmm1[6],xmm5[6],xmm1[7],xmm5[7]
	pxor	xmm1, xmm7
	movdqa	xmm4, xmm3
	pand	xmm4, xmmword ptr [rip + .LCPI5_9]
	movdqa	xmm5, xmm4
	pmulhuw	xmm5, xmm15
	pmullw	xmm4, xmm15
	movdqa	xmm7, xmm4
	punpckhwd	xmm7, xmm5              # xmm7 = xmm7[4],xmm5[4],xmm7[5],xmm5[5],xmm7[6],xmm5[6],xmm7[7],xmm5[7]
	pxor	xmm7, xmm1
	pxor	xmm7, xmm2
	punpcklwd	xmm4, xmm5              # xmm4 = xmm4[0],xmm5[0],xmm4[1],xmm5[1],xmm4[2],xmm5[2],xmm4[3],xmm5[3]
	pxor	xmm4, xmm6
	movdqa	xmm6, xmm9
	pxor	xmm4, xmm0
	pand	xmm3, xmm11
	movdqa	xmm0, xmm3
	pmulhuw	xmm0, xmm15
	pmullw	xmm3, xmm15
	movdqa	xmm2, xmm3
	punpcklwd	xmm2, xmm0              # xmm2 = xmm2[0],xmm0[0],xmm2[1],xmm0[1],xmm2[2],xmm0[2],xmm2[3],xmm0[3]
	pxor	xmm2, xmm4
	punpckhwd	xmm3, xmm0              # xmm3 = xmm3[4],xmm0[4],xmm3[5],xmm0[5],xmm3[6],xmm0[6],xmm3[7],xmm0[7]
	pxor	xmm3, xmm7
	movdqa	xmm7, xmm10
	movdqa	xmm0, xmm2
	pand	xmm0, xmm12
	movdqa	xmm1, xmm3
	pand	xmm1, xmm12
	movdqa	xmm4, xmm1
	psrld	xmm4, 9
	psrld	xmm1, 12
	pxor	xmm1, xmm4
	movdqa	xmm4, xmm0
	psrld	xmm4, 9
	psrld	xmm0, 12
	pxor	xmm0, xmm4
	pxor	xmm1, xmm3
	pxor	xmm0, xmm2
	movdqa	xmm2, xmm0
	pand	xmm2, xmm13
	movdqa	xmm3, xmm1
	pand	xmm3, xmm13
	movdqa	xmm4, xmm3
	psrld	xmm4, 9
	psrld	xmm3, 12
	por	xmm3, xmm4
	movdqa	xmm4, xmm2
	psrld	xmm4, 9
	psrld	xmm2, 12
	por	xmm2, xmm4
	pand	xmm0, xmm14
	pxor	xmm0, xmm2
	pand	xmm1, xmm14
	pxor	xmm1, xmm3
	packssdw	xmm0, xmm1
	movdqu	xmm1, xmmword ptr [rax + 2*r8]
	pxor	xmm1, xmm0
	movdqu	xmmword ptr [rax + 2*r8], xmm1
	add	r8, 8
	cmp	r8, 64
	jne	.LBB5_2
# %bb.3:                                #   in Loop: Header=BB5_1 Depth=1
	inc	rcx
	add	rax, 2
	cmp	rcx, 64
	jne	.LBB5_1
# %bb.4:
	mov	eax, 127
	movzx	edx, word ptr [rsp + 14]
	.p2align	4, 0x90
.LBB5_5:                                # =>This Inner Loop Header: Depth=1
	movzx	ecx, word ptr [rsp + 2*rax - 114]
	xor	word ptr [rsp + 2*rax - 236], cx
	xor	edx, ecx
	mov	word ptr [rsp + 2*rax - 240], dx
	add	ecx, ecx
	mov	edx, ecx
	and	edx, 114688
	shr	edx, 9
	mov	esi, ecx
	shr	esi, 14
	lea	edx, [rdx + 4*rsi]
	mov	esi, ecx
	and	esi, 12288
	mov	r8d, esi
	shr	r8d, 9
	shr	esi, 12
	or	esi, r8d
	and	ecx, 4094
	xor	ecx, edx
	xor	ecx, esi
	xor	cx, word ptr [rsp + 2*rax - 242]
	mov	word ptr [rsp + 2*rax - 242], cx
	dec	rax
	mov	edx, ecx
	cmp	rax, 64
	ja	.LBB5_5
# %bb.6:
	movaps	xmm0, xmmword ptr [rsp]
	movups	xmmword ptr [rdi + 112], xmm0
	movaps	xmm0, xmmword ptr [rsp - 16]
	movups	xmmword ptr [rdi + 96], xmm0
	movaps	xmm0, xmmword ptr [rsp - 32]
	movups	xmmword ptr [rdi + 80], xmm0
	movaps	xmm0, xmmword ptr [rsp - 48]
	movups	xmmword ptr [rdi + 64], xmm0
	movaps	xmm0, xmmword ptr [rsp - 112]
	movaps	xmm1, xmmword ptr [rsp - 96]
	movaps	xmm2, xmmword ptr [rsp - 80]
	movaps	xmm3, xmmword ptr [rsp - 64]
	movups	xmmword ptr [rdi + 48], xmm3
	movups	xmmword ptr [rdi + 32], xmm2
	movups	xmmword ptr [rdi + 16], xmm1
	movups	xmmword ptr [rdi], xmm0
	add	rsp, 152
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end5:
	.size	PQCLEAN_MCELIECE348864_CLEAN_GF_mul, .Lfunc_end5-PQCLEAN_MCELIECE348864_CLEAN_GF_mul
	.cfi_endproc
                                        # -- End function
	.ident	"Debian clang version 19.1.7 (++20250114103228+cd708029e0b2-1~exp1~20250114103334.78)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
