	.file	"main.cpp"
	.intel_syntax noprefix
	.text
.Ltext0:
	.file 0 "/home/kols/uni/pn/src/sprawdziany/spr2" "main.cpp"
	.globl	_Z7iloczynid
	.type	_Z7iloczynid, @function
_Z7iloczynid:
.LFB0:
	.file 1 "main.cpp"
	.loc 1 5 32
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	DWORD PTR -4[rbp], edi
	movsd	QWORD PTR -16[rbp], xmm0
	.loc 1 6 12
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -4[rbp]
	mulsd	xmm0, QWORD PTR -16[rbp]
	.loc 1 6 18
	mulsd	xmm0, QWORD PTR -16[rbp]
	.loc 1 7 1
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	_Z7iloczynid, .-_Z7iloczynid
	.section	.rodata
.LC0:
	.string	" # %f / %d \n"
	.text
	.globl	_Z6ilorazid
	.type	_Z6ilorazid, @function
_Z6ilorazid:
.LFB1:
	.loc 1 9 31
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	DWORD PTR -4[rbp], edi
	movsd	QWORD PTR -16[rbp], xmm0
	.loc 1 10 9
	mov	edx, DWORD PTR -4[rbp]
	mov	rax, QWORD PTR -16[rbp]
	lea	rcx, .LC0[rip]
	mov	esi, edx
	movq	xmm0, rax
	mov	rdi, rcx
	mov	eax, 1
	call	printf@PLT
	.loc 1 11 3
	cmp	DWORD PTR -4[rbp], 0
	je	.L4
	.loc 1 12 14
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, DWORD PTR -4[rbp]
	.loc 1 12 15
	movsd	xmm0, QWORD PTR -16[rbp]
	divsd	xmm0, xmm1
	jmp	.L5
.L4:
	.loc 1 14 15
	movsd	xmm0, QWORD PTR -16[rbp]
	mulsd	xmm0, xmm0
.L5:
	.loc 1 15 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	_Z6ilorazid, .-_Z6ilorazid
	.globl	_Z6helperiiiiiidddddd
	.type	_Z6helperiiiiiidddddd, @function
_Z6helperiiiiiidddddd:
.LFB2:
	.loc 1 17 80
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	DWORD PTR -4[rbp], edi
	mov	DWORD PTR -8[rbp], esi
	mov	DWORD PTR -12[rbp], edx
	mov	DWORD PTR -16[rbp], ecx
	mov	DWORD PTR -20[rbp], r8d
	mov	DWORD PTR -24[rbp], r9d
	movsd	QWORD PTR -32[rbp], xmm0
	movsd	QWORD PTR -40[rbp], xmm1
	movsd	QWORD PTR -48[rbp], xmm2
	movsd	QWORD PTR -56[rbp], xmm3
	movsd	QWORD PTR -64[rbp], xmm4
	movsd	QWORD PTR -72[rbp], xmm5
	.loc 1 18 16
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -4[rbp]
	movapd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR -32[rbp]
	.loc 1 18 19
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -8[rbp]
	addsd	xmm0, xmm1
	.loc 1 18 22
	movapd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR -40[rbp]
	.loc 1 18 25
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -12[rbp]
	addsd	xmm0, xmm1
	.loc 1 18 28
	movapd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR -48[rbp]
	.loc 1 18 31
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -16[rbp]
	addsd	xmm0, xmm1
	.loc 1 18 34
	movapd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR -56[rbp]
	.loc 1 18 37
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -20[rbp]
	addsd	xmm0, xmm1
	.loc 1 18 40
	movapd	xmm1, xmm0
	mulsd	xmm1, QWORD PTR -64[rbp]
	.loc 1 18 43
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, DWORD PTR -24[rbp]
	addsd	xmm0, xmm1
	.loc 1 18 47
	mulsd	xmm0, QWORD PTR -72[rbp]
	.loc 1 19 1
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	_Z6helperiiiiiidddddd, .-_Z6helperiiiiiidddddd
	.globl	_Z4duzaid
	.type	_Z4duzaid, @function
_Z4duzaid:
.LFB3:
	.loc 1 20 29
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	DWORD PTR -4[rbp], edi
	movsd	QWORD PTR -16[rbp], xmm0
	.loc 1 21 14
	movsd	xmm4, QWORD PTR -16[rbp]
	movsd	xmm3, QWORD PTR -16[rbp]
	movsd	xmm2, QWORD PTR -16[rbp]
	movsd	xmm1, QWORD PTR -16[rbp]
	movsd	xmm0, QWORD PTR -16[rbp]
	mov	rdi, QWORD PTR -16[rbp]
	mov	r9d, DWORD PTR -4[rbp]
	mov	r8d, DWORD PTR -4[rbp]
	mov	ecx, DWORD PTR -4[rbp]
	mov	edx, DWORD PTR -4[rbp]
	mov	esi, DWORD PTR -4[rbp]
	mov	eax, DWORD PTR -4[rbp]
	movapd	xmm5, xmm4
	movapd	xmm4, xmm3
	movapd	xmm3, xmm2
	movapd	xmm2, xmm1
	movapd	xmm1, xmm0
	movq	xmm0, rdi
	mov	edi, eax
	call	_Z6helperiiiiiidddddd
	.loc 1 22 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4duzaid, .-_Z4duzaid
	.globl	opcja
	.bss
	.align 4
	.type	opcja, @object
	.size	opcja, 4
opcja:
	.zero	4
	.text
	.globl	f
	.type	f, @function
f:
.LFB4:
	.loc 1 27 37
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	DWORD PTR -4[rbp], edi
	movsd	QWORD PTR -16[rbp], xmm0
	.loc 1 28 1
	mov	eax, DWORD PTR opcja[rip]
	cmp	eax, 3
	je	.L11
	cmp	eax, 3
	jg	.L12
	cmp	eax, 1
	je	.L13
	cmp	eax, 2
	je	.L14
	jmp	.L12
.L13:
	.loc 1 29 23
	mov	rdx, QWORD PTR -16[rbp]
	mov	eax, DWORD PTR -4[rbp]
	movq	xmm0, rdx
	mov	edi, eax
	call	_Z7iloczynid
	movq	rax, xmm0
	.loc 1 29 27
	jmp	.L15
.L14:
	.loc 1 30 22
	mov	rdx, QWORD PTR -16[rbp]
	mov	eax, DWORD PTR -4[rbp]
	movq	xmm0, rdx
	mov	edi, eax
	call	_Z6ilorazid
	movq	rax, xmm0
	.loc 1 30 26
	jmp	.L15
.L11:
	.loc 1 32 20
	mov	rdx, QWORD PTR -16[rbp]
	mov	eax, DWORD PTR -4[rbp]
	movq	xmm0, rdx
	mov	edi, eax
	call	_Z4duzaid
	movq	rax, xmm0
	.loc 1 32 24
	jmp	.L15
.L12:
	.loc 1 34 8
	mov	rax, QWORD PTR .LC1[rip]
.L15:
	.loc 1 35 1
	movq	xmm0, rax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	f, .-f
	.section	.rodata
.LC3:
	.string	"%f\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB5:
	.loc 1 37 11
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	.loc 1 38 7
	mov	DWORD PTR opcja[rip], 1
	.loc 1 39 7
	mov	rax, QWORD PTR .LC2[rip]
	mov	esi, 3
	movq	xmm0, rax
	mov	edi, 1
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 39 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 40 7 is_stmt 1
	mov	rax, QWORD PTR .LC2[rip]
	mov	esi, 3
	movq	xmm0, rax
	mov	edi, 2
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 40 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 41 7 is_stmt 1
	mov	rax, QWORD PTR .LC2[rip]
	mov	esi, 2
	movq	xmm0, rax
	mov	edi, 3
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 41 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 42 7 is_stmt 1
	mov	rax, QWORD PTR .LC4[rip]
	mov	esi, 1
	movq	xmm0, rax
	mov	edi, 4
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 42 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 43 7 is_stmt 1
	mov	DWORD PTR opcja[rip], 2
	.loc 1 44 7
	mov	rax, QWORD PTR .LC5[rip]
	mov	esi, 4
	movq	xmm0, rax
	mov	edi, 3
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 44 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 45 7 is_stmt 1
	mov	rax, QWORD PTR .LC2[rip]
	mov	esi, 0
	movq	xmm0, rax
	mov	edi, 2
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 45 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 46 7 is_stmt 1
	mov	DWORD PTR opcja[rip], 3
	.loc 1 47 7
	mov	rax, QWORD PTR .LC4[rip]
	mov	esi, 2
	movq	xmm0, rax
	mov	edi, 1
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 47 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 48 7 is_stmt 1
	mov	rax, QWORD PTR .LC2[rip]
	mov	esi, 1
	movq	xmm0, rax
	mov	edi, 1
	call	skladaj@PLT
	movq	rax, xmm0
	.loc 1 48 7 is_stmt 0 discriminator 1
	lea	rdx, .LC3[rip]
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 1
	call	printf@PLT
	.loc 1 49 8 is_stmt 1
	mov	eax, 0
	.loc 1 50 1
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC1:
	.long	0
	.long	0
	.align 8
.LC2:
	.long	0
	.long	1073741824
	.align 8
.LC4:
	.long	0
	.long	1072693248
	.align 8
.LC5:
	.long	0
	.long	1078853632
	.text
.Letext0:
	.file 2 "/usr/include/stdio.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x29b
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x5
	.long	.LASF20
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
	.uleb128 0x6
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
	.uleb128 0x7
	.long	0x6b
	.uleb128 0x8
	.byte	0x8
	.long	0x72
	.uleb128 0x9
	.long	.LASF21
	.byte	0x1
	.byte	0x19
	.byte	0x5
	.long	0x5d
	.uleb128 0x9
	.byte	0x3
	.quad	opcja
	.uleb128 0xa
	.long	.LASF11
	.byte	0x1
	.byte	0x3
	.byte	0x13
	.long	0xb3
	.long	0xb3
	.uleb128 0x3
	.long	0x5d
	.uleb128 0x3
	.long	0xb3
	.uleb128 0x3
	.long	0x5d
	.byte	0
	.uleb128 0x2
	.byte	0x8
	.byte	0x4
	.long	.LASF10
	.uleb128 0xb
	.long	.LASF12
	.byte	0x2
	.value	0x16e
	.byte	0xc
	.long	0x5d
	.long	0xd2
	.uleb128 0x3
	.long	0x77
	.uleb128 0xc
	.byte	0
	.uleb128 0xd
	.long	.LASF22
	.byte	0x1
	.byte	0x25
	.byte	0x5
	.long	0x5d
	.quad	.LFB5
	.quad	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0xe
	.string	"f"
	.byte	0x1
	.byte	0x1b
	.byte	0x13
	.long	0xb3
	.quad	.LFB4
	.quad	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.long	0x129
	.uleb128 0x1
	.string	"a"
	.byte	0x1b
	.byte	0x19
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.string	"x"
	.byte	0x1b
	.byte	0x23
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
	.uleb128 0x4
	.long	.LASF13
	.byte	0x14
	.long	.LASF15
	.long	0xb3
	.quad	.LFB3
	.quad	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.long	0x166
	.uleb128 0x1
	.string	"a"
	.byte	0x14
	.byte	0x11
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.string	"x"
	.byte	0x14
	.byte	0x1b
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
	.uleb128 0xf
	.long	.LASF14
	.byte	0x1
	.byte	0x10
	.byte	0x8
	.long	.LASF16
	.long	0xb3
	.quad	.LFB2
	.quad	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.long	0x226
	.uleb128 0x1
	.string	"a"
	.byte	0x10
	.byte	0x13
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.string	"b"
	.byte	0x10
	.byte	0x1a
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.string	"c"
	.byte	0x10
	.byte	0x21
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x1
	.string	"d"
	.byte	0x10
	.byte	0x28
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.string	"e"
	.byte	0x10
	.byte	0x2f
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x1
	.string	"f"
	.byte	0x10
	.byte	0x36
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x1
	.string	"x1"
	.byte	0x11
	.byte	0x16
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x1
	.string	"x2"
	.byte	0x11
	.byte	0x21
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x1
	.string	"x3"
	.byte	0x11
	.byte	0x2c
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x1
	.string	"x4"
	.byte	0x11
	.byte	0x37
	.long	0xb3
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x1
	.string	"x5"
	.byte	0x11
	.byte	0x42
	.long	0xb3
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x1
	.string	"x6"
	.byte	0x11
	.byte	0x4d
	.long	0xb3
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.byte	0
	.uleb128 0x4
	.long	.LASF17
	.byte	0x9
	.long	.LASF18
	.long	0xb3
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.long	0x263
	.uleb128 0x1
	.string	"a"
	.byte	0x9
	.byte	0x13
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.string	"x"
	.byte	0x9
	.byte	0x1d
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
	.uleb128 0x10
	.long	.LASF19
	.byte	0x1
	.byte	0x5
	.byte	0x8
	.long	.LASF23
	.long	0xb3
	.quad	.LFB0
	.quad	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x1
	.string	"a"
	.byte	0x5
	.byte	0x14
	.long	0x5d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x1
	.string	"x"
	.byte	0x5
	.byte	0x1e
	.long	0xb3
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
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
	.uleb128 0x5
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
	.uleb128 0x6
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
	.uleb128 0x7
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x34
	.byte	0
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xa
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
	.uleb128 0x3c
	.uleb128 0x19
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
	.byte	0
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
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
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
	.uleb128 0xf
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
	.uleb128 0x10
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
.LASF13:
	.string	"duza"
.LASF19:
	.string	"iloczyn"
.LASF7:
	.string	"short int"
.LASF22:
	.string	"main"
.LASF21:
	.string	"opcja"
.LASF16:
	.string	"_Z6helperiiiiiidddddd"
.LASF8:
	.string	"long int"
.LASF12:
	.string	"printf"
.LASF11:
	.string	"skladaj"
.LASF14:
	.string	"helper"
.LASF4:
	.string	"unsigned char"
.LASF6:
	.string	"signed char"
.LASF3:
	.string	"unsigned int"
.LASF5:
	.string	"short unsigned int"
.LASF9:
	.string	"char"
.LASF20:
	.string	"GNU C++17 15.2.1 20251112 -masm=intel -mtune=generic -march=x86-64 -g"
.LASF23:
	.string	"_Z7iloczynid"
.LASF2:
	.string	"long unsigned int"
.LASF10:
	.string	"double"
.LASF15:
	.string	"_Z4duzaid"
.LASF18:
	.string	"_Z6ilorazid"
.LASF17:
	.string	"iloraz"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/kols/uni/pn/src/sprawdziany/spr2"
.LASF0:
	.string	"main.cpp"
	.ident	"GCC: (GNU) 15.2.1 20251112"
	.section	.note.GNU-stack,"",@progbits
