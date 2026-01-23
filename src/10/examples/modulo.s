	.file	"modulo.cpp"
	.intel_syntax noprefix
	.text
#APP
	.globl _ZSt21ios_base_library_initv
	.section	.rodata
.LC0:
	.string	"c = "
.LC1:
	.string	"\n"
#NO_APP
	.text
	.globl	main
	.type	main, @function
main:
.LFB1984:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	DWORD PTR -12[rbp], 420
	mov	DWORD PTR -8[rbp], 2
	mov	edx, DWORD PTR -12[rbp]
	mov	eax, edx
	sar	eax, 31
	shr	eax, 31
	add	edx, eax
	and	edx, 1
	sub	edx, eax
	mov	DWORD PTR -4[rbp], edx
	lea	rdx, .LC0[rip]
	lea	rax, _ZSt4cout[rip]
	mov	rsi, rdx
	mov	rdi, rax
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	mov	rdx, rax
	mov	eax, DWORD PTR -4[rbp]
	mov	esi, eax
	mov	rdi, rdx
	call	_ZNSolsEi@PLT
	mov	rdx, rax
	lea	rax, .LC1[rip]
	mov	rsi, rax
	mov	rdi, rdx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1984:
	.size	main, .-main
	.ident	"GCC: (GNU) 15.2.1 20260103"
	.section	.note.GNU-stack,"",@progbits
