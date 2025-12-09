	.file	"main.cpp"
	.intel_syntax noprefix
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZN6BigIntC2Ej,"axG",@progbits,_ZN6BigIntC5Ej,comdat
	.align 2
	.weak	_ZN6BigIntC2Ej
	.type	_ZN6BigIntC2Ej, @function
_ZN6BigIntC2Ej:
.LFB1985:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	DWORD PTR -12[rbp], esi
	mov	rax, QWORD PTR -8[rbp]
	mov	edx, DWORD PTR -12[rbp]
	mov	DWORD PTR [rax], edx
	mov	eax, DWORD PTR -12[rbp]
	movabs	rdx, 2305843009213693950
	cmp	rdx, rax
	jb	.L2
	sal	rax, 2
	jmp	.L4
.L2:
	call	__cxa_throw_bad_array_new_length@PLT
.L4:
	mov	rdi, rax
	call	_Znam@PLT
	mov	rdx, rax
	mov	rax, QWORD PTR -8[rbp]
	mov	QWORD PTR 8[rax], rdx
	mov	rax, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR 8[rax]
	mov	edx, DWORD PTR -12[rbp]
	mov	esi, edx
	mov	rdi, rax
	call	_Z5zerujPjj@PLT
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1985:
	.size	_ZN6BigIntC2Ej, .-_ZN6BigIntC2Ej
	.weak	_ZN6BigIntC1Ej
	.set	_ZN6BigIntC1Ej,_ZN6BigIntC2Ej
	.section	.text._ZN6BigIntD2Ev,"axG",@progbits,_ZN6BigIntD5Ev,comdat
	.align 2
	.weak	_ZN6BigIntD2Ev
	.type	_ZN6BigIntD2Ev, @function
_ZN6BigIntD2Ev:
.LFB1992:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	rax, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR 8[rax]
	test	rax, rax
	je	.L7
	mov	rax, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR 8[rax]
	mov	rdi, rax
	call	_ZdaPv@PLT
.L7:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1992:
	.size	_ZN6BigIntD2Ev, .-_ZN6BigIntD2Ev
	.weak	_ZN6BigIntD1Ev
	.set	_ZN6BigIntD1Ev,_ZN6BigIntD2Ev
	.text
	.align 2
	.globl	_ZN6BigInt5dodajEj
	.type	_ZN6BigInt5dodajEj, @function
_ZN6BigInt5dodajEj:
.LFB1994:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	DWORD PTR -12[rbp], esi
	mov	eax, 0
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1994:
	.size	_ZN6BigInt5dodajEj, .-_ZN6BigInt5dodajEj
	.align 2
	.globl	_ZN6BigInt6pomnozEj
	.type	_ZN6BigInt6pomnozEj, @function
_ZN6BigInt6pomnozEj:
.LFB1995:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	DWORD PTR -12[rbp], esi
	mov	eax, 0
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1995:
	.size	_ZN6BigInt6pomnozEj, .-_ZN6BigInt6pomnozEj
	.align 2
	.globl	_ZN6BigInt14podzielZResztaEj
	.type	_ZN6BigInt14podzielZResztaEj, @function
_ZN6BigInt14podzielZResztaEj:
.LFB1996:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	DWORD PTR -12[rbp], esi
	mov	eax, 0
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1996:
	.size	_ZN6BigInt14podzielZResztaEj, .-_ZN6BigInt14podzielZResztaEj
	.globl	main
	.type	main, @function
main:
.LFB1997:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1997
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 40
	.cfi_offset 3, -24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -24[rbp], rax
	xor	eax, eax
	lea	rax, -48[rbp]
	mov	esi, 2
	mov	rdi, rax
.LEHB0:
	call	_ZN6BigIntC1Ej
.LEHE0:
	lea	rax, -48[rbp]
	mov	esi, 2
	mov	rdi, rax
	call	_ZN6BigInt5dodajEj
	mov	rax, QWORD PTR -40[rbp]
	lea	rdx, _ZSt4cout[rip]
	mov	rsi, rax
	mov	rdi, rdx
.LEHB1:
	call	_ZNSolsEPKv@PLT
	mov	rdx, QWORD PTR _ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_@GOTPCREL[rip]
	mov	rsi, rdx
	mov	rdi, rax
	call	_ZNSolsEPFRSoS_E@PLT
.LEHE1:
	mov	ebx, 0
	lea	rax, -48[rbp]
	mov	rdi, rax
	call	_ZN6BigIntD1Ev
	mov	eax, ebx
	mov	rdx, QWORD PTR -24[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L18
	jmp	.L20
.L19:
	mov	rbx, rax
	lea	rax, -48[rbp]
	mov	rdi, rax
	call	_ZN6BigIntD1Ev
	mov	rax, rbx
	mov	rdx, QWORD PTR -24[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L17
	call	__stack_chk_fail@PLT
.L17:
	mov	rdi, rax
.LEHB2:
	call	_Unwind_Resume@PLT
.LEHE2:
.L20:
	call	__stack_chk_fail@PLT
.L18:
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1997:
	.section	.gcc_except_table,"a",@progbits
.LLSDA1997:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1997-.LLSDACSB1997
.LLSDACSB1997:
	.uleb128 .LEHB0-.LFB1997
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1997
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L19-.LFB1997
	.uleb128 0
	.uleb128 .LEHB2-.LFB1997
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE1997:
	.text
	.size	main, .-main
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.globl	__gxx_personality_v0
	.ident	"GCC: (GNU) 15.2.1 20251112"
	.section	.note.GNU-stack,"",@progbits
