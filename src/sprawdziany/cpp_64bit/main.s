	.file	"main.cpp"
	.intel_syntax noprefix
	.text
.Ltext0:
	.file 0 "/home/kols/uni/pn/src/sprawdziany/cpp_64bit" "main.cpp"
	.globl	_Z7iloczyndi
	.type	_Z7iloczyndi, @function
_Z7iloczyndi:
.LFB0:
	.file 1 "main.cpp"
	.loc 1 14 32
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	movsd	QWORD PTR -8[rbp], xmm0
	mov	DWORD PTR -12[rbp], edi
	.loc 1 15 12
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -12[rbp]
	mulsd	xmm0, QWORD PTR -8[rbp]
	.loc 1 15 18
	mulsd	xmm0, QWORD PTR -8[rbp]
	.loc 1 16 1
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7iloczyndi, .-_Z7iloczyndi
	.globl	_Z6helperdddddddiiiiiii
	.type	_Z6helperdddddddiiiiiii, @function
_Z6helperdddddddiiiiiii:
.LFB1:
	.loc 1 19 70
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	movsd	QWORD PTR -8[rbp], xmm0
	movsd	QWORD PTR -16[rbp], xmm1
	movsd	QWORD PTR -24[rbp], xmm2
	movsd	QWORD PTR -32[rbp], xmm3
	movsd	QWORD PTR -40[rbp], xmm4
	movsd	QWORD PTR -48[rbp], xmm5
	movsd	QWORD PTR -56[rbp], xmm6
	mov	DWORD PTR -60[rbp], edi
	mov	DWORD PTR -64[rbp], esi
	mov	DWORD PTR -68[rbp], edx
	mov	DWORD PTR -72[rbp], ecx
	mov	DWORD PTR -76[rbp], r8d
	mov	DWORD PTR -80[rbp], r9d
	.loc 1 20 11
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -60[rbp]
	mulsd	xmm0, QWORD PTR -8[rbp]
	.loc 1 20 17
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, DWORD PTR -64[rbp]
	movapd	xmm2, xmm1
	mulsd	xmm2, QWORD PTR -16[rbp]
	.loc 1 20 14
	movapd	xmm1, xmm0
	subsd	xmm1, xmm2
	.loc 1 20 23
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -68[rbp]
	mulsd	xmm0, QWORD PTR -24[rbp]
	.loc 1 20 20
	addsd	xmm0, xmm1
	.loc 1 20 29
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, DWORD PTR -72[rbp]
	movapd	xmm2, xmm1
	mulsd	xmm2, QWORD PTR -32[rbp]
	.loc 1 20 26
	movapd	xmm1, xmm0
	subsd	xmm1, xmm2
	.loc 1 20 35
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -76[rbp]
	mulsd	xmm0, QWORD PTR -40[rbp]
	.loc 1 20 32
	addsd	xmm0, xmm1
	.loc 1 20 41
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, DWORD PTR -80[rbp]
	movapd	xmm2, xmm1
	mulsd	xmm2, QWORD PTR -48[rbp]
	.loc 1 20 38
	movapd	xmm1, xmm0
	subsd	xmm1, xmm2
	.loc 1 20 47
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR 16[rbp]
	mulsd	xmm0, QWORD PTR -56[rbp]
	.loc 1 20 48
	addsd	xmm0, xmm1
	.loc 1 21 1
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	_Z6helperdddddddiiiiiii, .-_Z6helperdddddddiiiiiii
	.globl	_Z4duzadi
	.type	_Z4duzadi, @function
_Z4duzadi:
.LFB2:
	.loc 1 22 29
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	movsd	QWORD PTR -8[rbp], xmm0
	mov	DWORD PTR -12[rbp], edi
	.loc 1 23 15
	mov	r9d, DWORD PTR -12[rbp]
	mov	r10d, DWORD PTR -12[rbp]
	mov	ecx, DWORD PTR -12[rbp]
	mov	edx, DWORD PTR -12[rbp]
	mov	esi, DWORD PTR -12[rbp]
	mov	edi, DWORD PTR -12[rbp]
	movsd	xmm5, QWORD PTR -8[rbp]
	movsd	xmm4, QWORD PTR -8[rbp]
	movsd	xmm3, QWORD PTR -8[rbp]
	movsd	xmm2, QWORD PTR -8[rbp]
	movsd	xmm1, QWORD PTR -8[rbp]
	movsd	xmm0, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR -8[rbp]
	mov	r8d, DWORD PTR -12[rbp]
	push	r8
	mov	r8d, r10d
	movapd	xmm6, xmm5
	movapd	xmm5, xmm4
	movapd	xmm4, xmm3
	movapd	xmm3, xmm2
	movapd	xmm2, xmm1
	movapd	xmm1, xmm0
	movq	xmm0, rax
	call	_Z6helperdddddddiiiiiii
	add	rsp, 8
	.loc 1 24 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4duzadi, .-_Z4duzadi
	.section	.rodata
.LC0:
	.string	" > %f / %d \n"
	.text
	.globl	_Z6ilorazdi
	.type	_Z6ilorazdi, @function
_Z6ilorazdi:
.LFB3:
	.loc 1 26 32
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	movsd	QWORD PTR -8[rbp], xmm0
	mov	DWORD PTR -12[rbp], edi
	.loc 1 27 9
	mov	edx, DWORD PTR -12[rbp]
	mov	rax, QWORD PTR -8[rbp]
	lea	rcx, .LC0[rip]
	mov	esi, edx
	movq	xmm0, rax
	mov	rdi, rcx
	mov	eax, 1
	call	printf@PLT
	.loc 1 28 3
	cmp	DWORD PTR -12[rbp], 0
	je	.L8
	.loc 1 29 14
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, DWORD PTR -12[rbp]
	.loc 1 29 15
	movsd	xmm0, QWORD PTR -8[rbp]
	divsd	xmm0, xmm1
	jmp	.L9
.L8:
	.loc 1 31 15
	movsd	xmm0, QWORD PTR -8[rbp]
	mulsd	xmm0, xmm0
.L9:
	.loc 1 32 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	_Z6ilorazdi, .-_Z6ilorazdi
	.section	.rodata
.LC2:
	.string	"%f\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB4:
	.loc 1 34 11
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	.loc 1 34 11
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	.loc 1 35 6
	mov	DWORD PTR -48[rbp], 1
	mov	DWORD PTR -44[rbp], 2
	mov	DWORD PTR -40[rbp], 3
	mov	DWORD PTR -36[rbp], 4
	mov	DWORD PTR -32[rbp], -5
	mov	DWORD PTR -28[rbp], 6
	mov	DWORD PTR -24[rbp], 7
	.loc 1 36 8
	lea	rdx, _Z7iloczyndi[rip]
	lea	rcx, -48[rbp]
	mov	rax, QWORD PTR .LC1[rip]
	mov	rsi, rcx
	mov	edi, 7
	movq	xmm0, rax
	call	_Z10najwiekszadiPiPFddiE@PLT
	movq	rax, xmm0
	.loc 1 36 8 is_stmt 0 discriminator 2
	lea	rdx, .LC2[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 37 8 is_stmt 1
	lea	rdx, _Z7iloczyndi[rip]
	lea	rcx, -48[rbp]
	mov	rax, QWORD PTR .LC1[rip]
	mov	rsi, rcx
	mov	edi, 1
	movq	xmm0, rax
	call	_Z10najwiekszadiPiPFddiE@PLT
	movq	rax, xmm0
	.loc 1 37 8 is_stmt 0 discriminator 2
	lea	rdx, .LC2[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 38 8 is_stmt 1
	lea	rdx, _Z7iloczyndi[rip]
	lea	rcx, -48[rbp]
	mov	rax, QWORD PTR .LC1[rip]
	mov	rsi, rcx
	mov	edi, 2
	movq	xmm0, rax
	call	_Z10najwiekszadiPiPFddiE@PLT
	movq	rax, xmm0
	.loc 1 38 8 is_stmt 0 discriminator 2
	lea	rdx, .LC2[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 39 8 is_stmt 1
	lea	rdx, _Z4duzadi[rip]
	lea	rcx, -48[rbp]
	mov	rax, QWORD PTR .LC3[rip]
	mov	rsi, rcx
	mov	edi, 7
	movq	xmm0, rax
	call	_Z10najwiekszadiPiPFddiE@PLT
	movq	rax, xmm0
	.loc 1 39 8 is_stmt 0 discriminator 2
	lea	rdx, .LC2[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 40 8 is_stmt 1
	lea	rdx, _Z6ilorazdi[rip]
	lea	rcx, -48[rbp]
	mov	rax, QWORD PTR .LC4[rip]
	mov	rsi, rcx
	mov	edi, 3
	movq	xmm0, rax
	call	_Z10najwiekszadiPiPFddiE@PLT
	movq	rax, xmm0
	.loc 1 40 8 is_stmt 0 discriminator 2
	lea	rdx, .LC2[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 41 12 is_stmt 1
	mov	eax, 0
	.loc 1 42 1
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L12
	call	__stack_chk_fail@PLT
.L12:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC1:
	.long	0
	.long	1073741824
	.align 8
.LC3:
	.long	0
	.long	-1072693248
	.align 8
.LC4:
	.long	0
	.long	1074790400
	.text
.Letext0:
	.file 2 "/usr/include/stdio.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x2b8
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x6
	.long	.LASF19
	.byte	0x21
	.byte	0x4
	.long	0x313e7
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.long	.LASF3
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.long	.LASF4
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x2
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0x7
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0x8
	.long	0x6b
	.uleb128 0x4
	.long	0x72
	.uleb128 0x9
	.long	.LASF20
	.byte	0x1
	.byte	0xc
	.byte	0x8
	.long	.LASF21
	.long	0xa5
	.long	0xa5
	.uleb128 0x3
	.long	0xa5
	.uleb128 0x3
	.long	0x5d
	.uleb128 0x3
	.long	0xac
	.uleb128 0x3
	.long	0xb1
	.byte	0
	.uleb128 0x2
	.byte	0x8
	.byte	0x4
	.long	.LASF10
	.uleb128 0x4
	.long	0x5d
	.uleb128 0x4
	.long	0xb6
	.uleb128 0xa
	.long	0xa5
	.long	0xca
	.uleb128 0x3
	.long	0xa5
	.uleb128 0x3
	.long	0x5d
	.byte	0
	.uleb128 0xb
	.long	.LASF22
	.byte	0x2
	.value	0x16e
	.byte	0xc
	.long	0x5d
	.long	0xe2
	.uleb128 0x3
	.long	0x77
	.uleb128 0xc
	.byte	0
	.uleb128 0xd
	.long	.LASF17
	.byte	0x1
	.byte	0x22
	.byte	0x5
	.long	0x5d
	.quad	.LFB4
	.quad	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.long	0x112
	.uleb128 0xe
	.string	"a"
	.byte	0x1
	.byte	0x23
	.byte	0x6
	.long	0x112
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.byte	0
	.uleb128 0xf
	.long	0x5d
	.long	0x122
	.uleb128 0x10
	.long	0x33
	.byte	0x6
	.byte	0
	.uleb128 0x5
	.long	.LASF11
	.byte	0x1a
	.long	.LASF13
	.long	0xa5
	.quad	.LFB3
	.quad	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.long	0x15f
	.uleb128 0x1
	.string	"x"
	.byte	0x1a
	.byte	0x17
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.string	"a"
	.byte	0x1a
	.byte	0x1e
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.byte	0
	.uleb128 0x5
	.long	.LASF12
	.byte	0x16
	.long	.LASF14
	.long	0xa5
	.quad	.LFB2
	.quad	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.long	0x19c
	.uleb128 0x1
	.string	"x"
	.byte	0x16
	.byte	0x14
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.string	"a"
	.byte	0x16
	.byte	0x1b
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.byte	0
	.uleb128 0x11
	.long	.LASF15
	.byte	0x1
	.byte	0x12
	.byte	0x8
	.long	.LASF16
	.long	0xa5
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.long	0x280
	.uleb128 0x1
	.string	"x1"
	.byte	0x12
	.byte	0x16
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.string	"x2"
	.byte	0x12
	.byte	0x21
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.string	"x3"
	.byte	0x12
	.byte	0x2c
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x1
	.string	"x4"
	.byte	0x12
	.byte	0x37
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x1
	.string	"x5"
	.byte	0x12
	.byte	0x42
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x1
	.string	"x6"
	.byte	0x12
	.byte	0x4d
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x1
	.string	"x7"
	.byte	0x12
	.byte	0x58
	.long	0xa5
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x1
	.string	"a1"
	.byte	0x13
	.byte	0x13
	.long	0x5d
	.uleb128 0x3
	.byte	0x91
	.sleb128 -76
	.uleb128 0x1
	.string	"a2"
	.byte	0x13
	.byte	0x1b
	.long	0x5d
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x1
	.string	"a3"
	.byte	0x13
	.byte	0x23
	.long	0x5d
	.uleb128 0x3
	.byte	0x91
	.sleb128 -84
	.uleb128 0x1
	.string	"a4"
	.byte	0x13
	.byte	0x2b
	.long	0x5d
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x1
	.string	"a5"
	.byte	0x13
	.byte	0x33
	.long	0x5d
	.uleb128 0x3
	.byte	0x91
	.sleb128 -92
	.uleb128 0x1
	.string	"a6"
	.byte	0x13
	.byte	0x3b
	.long	0x5d
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x1
	.string	"a7"
	.byte	0x13
	.byte	0x43
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.byte	0
	.uleb128 0x12
	.long	.LASF18
	.byte	0x1
	.byte	0xe
	.byte	0x8
	.long	.LASF23
	.long	0xa5
	.quad	.LFB0
	.quad	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x1
	.string	"x"
	.byte	0xe
	.byte	0x17
	.long	0xa5
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.string	"a"
	.byte	0xe
	.byte	0x1e
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x90
	.uleb128 0xb
	.uleb128 0x91
	.uleb128 0x6
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF12:
	.string	"duza"
.LASF16:
	.string	"_Z6helperdddddddiiiiiii"
.LASF7:
	.string	"short int"
.LASF17:
	.string	"main"
.LASF8:
	.string	"long int"
.LASF22:
	.string	"printf"
.LASF23:
	.string	"_Z7iloczyndi"
.LASF18:
	.string	"iloczyn"
.LASF21:
	.string	"_Z10najwiekszadiPiPFddiE"
.LASF4:
	.string	"unsigned char"
.LASF6:
	.string	"signed char"
.LASF3:
	.string	"unsigned int"
.LASF13:
	.string	"_Z6ilorazdi"
.LASF5:
	.string	"short unsigned int"
.LASF9:
	.string	"char"
.LASF19:
	.string	"GNU C++17 15.2.1 20251112 -masm=intel -mtune=generic -march=x86-64 -g"
.LASF14:
	.string	"_Z4duzadi"
.LASF15:
	.string	"helper"
.LASF2:
	.string	"long unsigned int"
.LASF10:
	.string	"double"
.LASF11:
	.string	"iloraz"
.LASF20:
	.string	"najwieksza"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"main.cpp"
.LASF1:
	.string	"/home/kols/uni/pn/src/sprawdziany/cpp_64bit"
	.ident	"GCC: (GNU) 15.2.1 20251112"
	.section	.note.GNU-stack,"",@progbits
