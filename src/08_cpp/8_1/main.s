	.file	"main.cpp"
	.intel_syntax noprefix
	.text
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	call	_Z4testIhEvv
	call	_Z4testIjEvv
	mov	eax, 0
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata
.LC0:
	.string	"%u  %u\n"
.LC1:
	.string	"--------"
	.section	.text._Z4testIhEvv,"axG",@progbits,_Z4testIhEvv,comdat
	.weak	_Z4testIhEvv
	.type	_Z4testIhEvv, @function
_Z4testIhEvv:
.LFB2:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 24
	.cfi_offset 3, -24
	mov	BYTE PTR -18[rbp], 1
	mov	BYTE PTR -17[rbp], 127
	; ---------------------------
	; pierwszy argument (x) idzie do RDI
	; drugi argument (n) idzie do RSI
	; wynik dla wersji unsigned char jest w AL
	movzx	eax, BYTE PTR -17[rbp]
	mov	esi, 1
	mov	edi, eax
	call	_Z6rotatehi@PLT
	movzx	ebx, al
	; ---------------------------
	movzx	eax, BYTE PTR -18[rbp]
	mov	esi, 1
	mov	edi, eax
	call	_Z6rotatehi@PLT
	movzx	eax, al
	lea	rcx, .LC0[rip]
	mov	edx, ebx
	mov	esi, eax
	mov	rdi, rcx
	mov	eax, 0
	call	printf@PLT
	movzx	eax, BYTE PTR -17[rbp]
	mov	esi, 8
	mov	edi, eax
	call	_Z6rotatehi@PLT
	movzx	ebx, al
	movzx	eax, BYTE PTR -18[rbp]
	mov	esi, 8
	mov	edi, eax
	call	_Z6rotatehi@PLT
	movzx	eax, al
	lea	rcx, .LC0[rip]
	mov	edx, ebx
	mov	esi, eax
	mov	rdi, rcx
	mov	eax, 0
	call	printf@PLT
	movzx	eax, BYTE PTR -17[rbp]
	mov	esi, 31
	mov	edi, eax
	call	_Z6rotatehi@PLT
	movzx	ebx, al
	movzx	eax, BYTE PTR -18[rbp]
	mov	esi, 31
	mov	edi, eax
	call	_Z6rotatehi@PLT
	movzx	eax, al
	lea	rcx, .LC0[rip]
	mov	edx, ebx
	mov	esi, eax
	mov	rdi, rcx
	mov	eax, 0
	call	printf@PLT
	lea	rax, .LC1[rip]
	mov	rdi, rax
	call	puts@PLT
	nop
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	_Z4testIhEvv, .-_Z4testIhEvv
	.section	.text._Z4testIjEvv,"axG",@progbits,_Z4testIjEvv,comdat
	.weak	_Z4testIjEvv
	.type	_Z4testIjEvv, @function
_Z4testIjEvv:
.LFB3:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 24
	.cfi_offset 3, -24
	mov	DWORD PTR -24[rbp], 1
	mov	DWORD PTR -20[rbp], 127
	; -------------------------
	; pierwszy argument (x) idzie do EDI
	; drugi argument (n) idzie do ESI
	; wynik dla wersji unsigned int jest w EAX
	mov	eax, DWORD PTR -20[rbp]
	mov	esi, 1
	mov	edi, eax
	call	_Z6rotateji@PLT
	mov	ebx, eax
	; -------------------------
	mov	eax, DWORD PTR -24[rbp]
	mov	esi, 1
	mov	edi, eax
	call	_Z6rotateji@PLT
	mov	ecx, eax
	lea	rax, .LC0[rip]
	mov	edx, ebx
	mov	esi, ecx
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	eax, DWORD PTR -20[rbp]
	mov	esi, 8
	mov	edi, eax
	call	_Z6rotateji@PLT
	mov	ebx, eax
	mov	eax, DWORD PTR -24[rbp]
	mov	esi, 8
	mov	edi, eax
	call	_Z6rotateji@PLT
	mov	ecx, eax
	lea	rax, .LC0[rip]
	mov	edx, ebx
	mov	esi, ecx
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	mov	eax, DWORD PTR -20[rbp]
	mov	esi, 31
	mov	edi, eax
	call	_Z6rotateji@PLT
	mov	ebx, eax
	mov	eax, DWORD PTR -24[rbp]
	mov	esi, 31
	mov	edi, eax
	call	_Z6rotateji@PLT
	mov	ecx, eax
	lea	rax, .LC0[rip]
	mov	edx, ebx
	mov	esi, ecx
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	lea	rax, .LC1[rip]
	mov	rdi, rax
	call	puts@PLT
	nop
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	_Z4testIjEvv, .-_Z4testIjEvv
	.ident	"GCC: (GNU) 15.2.1 20251112"
	.section	.note.GNU-stack,"",@progbits
