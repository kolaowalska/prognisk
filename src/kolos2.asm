%define x tword [ebp + 8]
%define tab dword [ebp + 20]
%define n dword [ebp + 24]

section .text
	global oblicz


; (tab[0] + x ) * tab[1] + x ...
oblicz:
	enter 0,0

	mov ecx, n
	
	fld x ; x
	fld1 ; 1,x
	.loop:
		cmp ecx, 0
		je .done
	
		mov eax, tab
		fmul [eax] ; tab[0], x

		fadd st1 ; tab[i] + x, x

		add tab, 4
		loop .loop
	
	
	.done:

	leave
	ret
