
   0x08049e1a <+0>:	endbr32
   0x08049e1e <+4>:	push   ebp
   0x08049e1f <+5>:	mov    ebp,esp
   0x08049e21 <+7>:	sub    esp,0x14
   0x08049e24 <+10>:	call   0x8049e7a <__x86.get_pc_thunk.ax>
   0x08049e29 <+15>:	add    eax,0xb91d7
   0x08049e2e <+20>:	mov    eax,DWORD PTR [ebp+0x8]
   0x08049e31 <+23>:	mov    WORD PTR [ebp-0x14],ax
   0x08049e35 <+27>:	mov    DWORD PTR [ebp-0x4],0x1
   0x08049e3c <+34>:	mov    WORD PTR [ebp-0x6],0x0
   0x08049e42 <+40>:	jmp    0x8049e59 <oblicz+63>
   0x08049e44 <+42>:	mov    eax,DWORD PTR [ebp-0x4]
   0x08049e47 <+45>:	imul   eax,DWORD PTR [ebp+0xc]
   0x08049e4b <+49>:	mov    DWORD PTR [ebp-0x4],eax
   0x08049e4e <+52>:	movzx  eax,WORD PTR [ebp-0x6]
   0x08049e52 <+56>:	add    eax,0x1
   0x08049e55 <+59>:	mov    WORD PTR [ebp-0x6],ax
   0x08049e59 <+63>:	movzx  eax,WORD PTR [ebp-0x6]
   0x08049e5d <+67>:	cmp    ax,WORD PTR [ebp-0x14]
   0x08049e61 <+71>:	jl     0x8049e44 <oblicz+42>
   0x08049e63 <+73>:	mov    eax,DWORD PTR [ebp-0x4]
   0x08049e66 <+76>:	cdq
   0x08049e67 <+77>:	shr    edx,0x1b
   0x08049e6a <+80>:	add    eax,edx
   0x08049e6c <+82>:	and    eax,0x1f
   0x08049e6f <+85>:	sub    eax,edx
   0x08049e71 <+87>:	mov    edx,eax
   0x08049e73 <+89>:	mov    eax,DWORD PTR [ebp+0x10]
   0x08049e76 <+92>:	add    eax,edx
   0x08049e78 <+94>:	leave
   0x08049e79 <+95>:	ret

