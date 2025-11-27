section .data

section .text
    global oblicz

%define a dword [ebp+8]
%define b dword [ebp+12]
%define c dword [ebp+16]
%define result dword [ebp-4] ; (-4,-3,-2,-1)
%define i word [ebp-6] ; (-6,-5)
%define stop_var word [ebp-20] ; (-20,-19)


oblicz:
   push ebp ; ramka stosu
   mov ebp, esp
   sub esp, 20 ; rezerwujemy 20 bajtow na zmienne lokalne

   ;tu jest jakies mambo dzambo, ja nie rozumiec   

   mov eax, a ; eax = a
   mov stop_var, ax ; warunek stopu = a (short - 2 bajty)
   mov result, 1 ; result = 1 (int - 4 bajty)
   mov i, 0 ; i = 0 (short - 2 bajty)

   petla:
      mov eax, result ; eax = result
      imul eax, b ; eax = eax * b (eax = result * b)
      mov result, eax ; result = eax = result*b

      movzx eax, i ; eax = i - rozszerzenie z 16 bitow do 32 (short => int)
      add eax, 1 ; eax = i + 1
      mov i, ax ; i = eax = i + 1 (wykonane zostalo i++)
      movzx eax, i ; eax = i (nowe i = i++) - znowu rozszerzamy z 16 do 32

      cmp ax, stop_var ; ax < stop_var = a
      jl petla

   mov eax, result ; eax = result

   cdq ; rozszerzamy o bit znaku czyli EAX => EDX:EAX
   shr edx, 27 ; przesuniecie bitowe w prawo o 27 bitow
   ; w przypadku liczby dodatniej edx i tak jest caly zerowy, wiec nic sie w zasadzie nie dzieje
   ; w przypadku liczby ujemnej edx cały w jedynkach i po przesunieciu,
   ; zostaje nam tylko 5 bitów jedynkowych => liczba 31

   add eax, edx ; eax += edx
   ; liczba dodatnia => eax + 0 = eax
   ; liczba ujemna => eax + 31 

   ;AND - operator bitowy, zwraca 1 - jezeli oba bity sa rowne 1
   ;                       zwraca 0 - jezeli sa 0 i 0, 1 i 0 oraz 0 i 1

   and eax, 31 ; robi nam dzialajace result % 32 dla liczb ujemnych 
   ; w przypadku liczby l. dodatniej po prostu modulo 32
   ; w przypadku ujemnej, robi nam liczbe dodatnia w zakresie 0-31
   ; i pozniej po odjeciu dostaniemy oczekiwane modulo

   sub eax, edx ; eax -= edx
   ; liczba dodatnia => eax - 0 = eax
   ; liczba ujemna => eax - edx = eax - 31

   mov edx, eax ; edx = eax = result % 32
   mov eax, c ; eax = c
   add eax, edx ; eax += edx <=> eax = c + result % 32
   leave
   ret  

   ; PRZYKLAD MAMBO JUMBO Z PRZESUNIECIEM BITOWYM - DODATNI
   ; eax = 37
   ; cdq - robi nam EDX'a wypelnionego zerami
   ; shr edx, 27 - nadal same zera
   ; add eax, edx - 37 + 0 = 37 
   ; and eax, 31
   ; 37 = 0010 0101
   ; 31 = 0001 1111
   ; AND = 00000101 <=> eax = 5
   ; sub eax, edx - 5 - 0 = 5
   ; eax = 5 --- 37 % 32 = 5 

   ; PRZYKLAD MAMBO JUMBO Z PRZESUNIECIEM BITOWYM - UJEMNY
   ; eax = -37
   ; cdq - robi nam EDX'a wypelnionego jedynkami
   ; shr edx, 27 - przesuniecie EDX'a o 27 bitow <=> EDX = 31 = 0000 0000 0000 0000 0000 0000 0001 1111
   ; add eax, edx - eax = -37 + 31 = -6
   ; and eax, 31
   ; -6 =  1111 1111 1111 1111 1111 1111 1111 1010
   ; 31 =  0000 0000 0000 0000 0000 0000 0001 1111
   ; AND = 0000 0000 0000 0000 0000 0000 0001 1010 <=> eax = 26
   ; sub eax, edx - 26 - 31 = -5
   ; eax = -5 --- -37 % 32 = -5 


