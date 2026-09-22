	.file	"main.cpp"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"%s: "
.LC1:
	.string	"%u "
	.text
	.type	_ZL9print_arrPKcPjj, @function
_ZL9print_arrPKcPjj:
.LFB0:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	DWORD PTR -36[rbp], edx
	mov	rax, QWORD PTR -24[rbp]
	lea	rdx, .LC0[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	printf@PLT
	mov	DWORD PTR -4[rbp], 0
	jmp	.L2
.L3:
	mov	eax, DWORD PTR -4[rbp]
	lea	rdx, 0[0+rax*4]
	mov	rax, QWORD PTR -32[rbp]
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	lea	rdx, .LC1[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	printf@PLT
	add	DWORD PTR -4[rbp], 1
.L2:
	mov	eax, DWORD PTR -4[rbp]
	cmp	eax, DWORD PTR -36[rbp]
	jb	.L3
	mov	edi, 10
	call	putchar@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	_ZL9print_arrPKcPjj, .-_ZL9print_arrPKcPjj
	.section	.rodata
.LC2:
	.string	"=== TEST kopiuj ==="
.LC3:
	.string	"src"
.LC4:
	.string	"dst"
.LC5:
	.string	"Expected: 1 2 3 4 5\n"
.LC6:
	.string	"dst (should remain unchanged)"
.LC7:
	.string	"Expected: 7 7 7\n"
.LC8:
	.string	"dst (first 2 copied)"
.LC9:
	.string	"Expected: 99 98 0 0\n"
	.text
	.type	_ZL11test_kopiujv, @function
_ZL11test_kopiujv:
.LFB1:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	lea	rax, .LC2[rip]
	mov	rdi, rax
	call	puts@PLT
	mov	DWORD PTR -64[rbp], 1
	mov	DWORD PTR -60[rbp], 2
	mov	DWORD PTR -56[rbp], 3
	mov	DWORD PTR -52[rbp], 4
	mov	DWORD PTR -48[rbp], 5
	mov	DWORD PTR -32[rbp], 0
	mov	DWORD PTR -28[rbp], 0
	mov	DWORD PTR -24[rbp], 0
	mov	DWORD PTR -20[rbp], 0
	mov	DWORD PTR -16[rbp], 0
	lea	rcx, -64[rbp]
	lea	rax, -32[rbp]
	mov	edx, 5
	mov	rsi, rcx
	mov	rdi, rax
	call	_Z6kopiujPjS_j@PLT
	lea	rax, -64[rbp]
	lea	rcx, .LC3[rip]
	mov	edx, 5
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, -32[rbp]
	lea	rcx, .LC4[rip]
	mov	edx, 5
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, .LC5[rip]
	mov	rdi, rax
	call	puts@PLT
	mov	DWORD PTR -64[rbp], 10
	mov	DWORD PTR -60[rbp], 20
	mov	DWORD PTR -56[rbp], 30
	mov	DWORD PTR -32[rbp], 7
	mov	DWORD PTR -28[rbp], 7
	mov	DWORD PTR -24[rbp], 7
	lea	rcx, -64[rbp]
	lea	rax, -32[rbp]
	mov	edx, 0
	mov	rsi, rcx
	mov	rdi, rax
	call	_Z6kopiujPjS_j@PLT
	lea	rax, -32[rbp]
	lea	rcx, .LC6[rip]
	mov	edx, 3
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, .LC7[rip]
	mov	rdi, rax
	call	puts@PLT
	mov	DWORD PTR -64[rbp], 99
	mov	DWORD PTR -60[rbp], 98
	mov	DWORD PTR -56[rbp], 97
	mov	DWORD PTR -52[rbp], 96
	mov	DWORD PTR -32[rbp], 0
	mov	DWORD PTR -28[rbp], 0
	mov	DWORD PTR -24[rbp], 0
	mov	DWORD PTR -20[rbp], 0
	lea	rcx, -64[rbp]
	lea	rax, -32[rbp]
	mov	edx, 2
	mov	rsi, rcx
	mov	rdi, rax
	call	_Z6kopiujPjS_j@PLT
	lea	rax, -32[rbp]
	lea	rcx, .LC8[rip]
	mov	edx, 4
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, .LC9[rip]
	mov	rdi, rax
	call	puts@PLT
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L5
	call	__stack_chk_fail@PLT
.L5:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	_ZL11test_kopiujv, .-_ZL11test_kopiujv
	.section	.rodata
.LC10:
	.string	"=== TEST zeruj ==="
.LC11:
	.string	"arr"
.LC12:
	.string	"Expected: 0 0 0 0 0\n"
.LC13:
	.string	"arr (unchanged)"
.LC14:
	.string	"Expected: 7 8 9\n"
.LC15:
	.string	"arr (first 2 zeroed)"
.LC16:
	.string	"Expected: 0 0 12 13\n"
	.text
	.type	_ZL10test_zerujv, @function
_ZL10test_zerujv:
.LFB2:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	lea	rax, .LC10[rip]
	mov	rdi, rax
	call	puts@PLT
	mov	DWORD PTR -32[rbp], 5
	mov	DWORD PTR -28[rbp], 4
	mov	DWORD PTR -24[rbp], 3
	mov	DWORD PTR -20[rbp], 2
	mov	DWORD PTR -16[rbp], 1
	lea	rax, -32[rbp]
	mov	esi, 5
	mov	rdi, rax
	call	_Z5zerujPjj@PLT
	lea	rax, -32[rbp]
	lea	rcx, .LC11[rip]
	mov	edx, 5
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, .LC12[rip]
	mov	rdi, rax
	call	puts@PLT
	mov	DWORD PTR -32[rbp], 7
	mov	DWORD PTR -28[rbp], 8
	mov	DWORD PTR -24[rbp], 9
	lea	rax, -32[rbp]
	mov	esi, 0
	mov	rdi, rax
	call	_Z5zerujPjj@PLT
	lea	rax, -32[rbp]
	lea	rcx, .LC13[rip]
	mov	edx, 3
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, .LC14[rip]
	mov	rdi, rax
	call	puts@PLT
	mov	DWORD PTR -32[rbp], 10
	mov	DWORD PTR -28[rbp], 11
	mov	DWORD PTR -24[rbp], 12
	mov	DWORD PTR -20[rbp], 13
	lea	rax, -32[rbp]
	mov	esi, 2
	mov	rdi, rax
	call	_Z5zerujPjj@PLT
	lea	rax, -32[rbp]
	lea	rcx, .LC15[rip]
	mov	edx, 4
	mov	rsi, rax
	mov	rdi, rcx
	call	_ZL9print_arrPKcPjj
	lea	rax, .LC16[rip]
	mov	rdi, rax
	call	puts@PLT
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L7
	call	__stack_chk_fail@PLT
.L7:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	_ZL10test_zerujv, .-_ZL10test_zerujv
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	call	_ZL11test_kopiujv
	call	_ZL10test_zerujv
	mov	eax, 0
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.ident	"GCC: (GNU) 15.2.1 20251112"
	.section	.note.GNU-stack,"",@progbits
