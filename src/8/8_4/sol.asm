global _ZplRK6BigIntS1_, _ZmiRK6BigIntS1_
extern _ZN6BigIntC2Ej ; BigInt::BigInt(unsigned int)

; ========================================================================
; OPERATOR +
; Friend BigInt operator+(const BigInt &a, const BigInt &b)
; Logic: Result = A + B
; ========================================================================
_ZplRK6BigIntS1_:
    ; ABI Inputs:
    ; rdi - Pointer to the "Result" object (allocated by caller)
    ; rsi - Pointer to BigInt A
    ; rdx - Pointer to BigInt B

    push rbx
    push r12
    push r13
    push r14
    push r15

    ; 1. Determine Sizes
    mov ecx, [rsi]      ; ecx = size A
    mov r8d, [rdx]      ; r8d = size B

    ; 2. Identify Larger and Smaller
    ; We want r12 to point to the Longer number, r13 to the Shorter
    cmp ecx, r8d
    jge .a_is_larger

    ; Case: B is larger
    mov r12, rdx        ; r12 = B (Longer)
    mov r13, rsi        ; r13 = A (Shorter)
    mov r14d, r8d       ; r14d = max_size
    mov r15d, ecx       ; r15d = min_size
    jmp .construct

.a_is_larger:
    ; Case: A is larger (or equal)
    mov r12, rsi        ; r12 = A (Longer)
    mov r13, rdx        ; r13 = B (Shorter)
    mov r14d, ecx       ; r14d = max_size
    mov r15d, r8d       ; r15d = min_size

.construct:
    ; 3. Construct Result Object
    ; We allocate (max_size + 1) to safely hold a potential final carry.

    push rdi            ; Save Result Pointer (Caller-saved)
    push r12            ; Save Longer Ptr
    push r13            ; Save Shorter Ptr
    push r14            ; Save max_size
    push r15            ; Save min_size

    ; Call BigInt constructor: BigInt(max_size + 1)
    ; rdi is already the 'this' pointer for the result
    lea esi, [r14d + 1] ; Arg: size = max_size + 1
    call _ZN6BigIntC2Ej

    pop r15
    pop r14
    pop r13
    pop r12
    pop rdi             ; Restore Result Pointer

    ; 4. Prepare Pointers for the Loop
    mov r8, [rdi + 8]   ; r8  = Result->dane
    mov r9, [r12 + 8]   ; r9  = Longer->dane
    mov r10, [r13 + 8]  ; r10 = Shorter->dane

    xor rcx, rcx        ; Loop Counter = 0
    xor rax, rax        ; Clear RAX for math
    clc                 ; Clear Carry Flag before starting

    ; ========================================================
    ; LOOP 1: Add both numbers (0 to min_size)
    ; ========================================================
.add_both_loop:
    cmp ecx, r15d       ; If counter >= min_size
    jge .add_tail_loop  ; Switch to processing only the tail

    mov eax, [r9 + 4*rcx]   ; Load Longer[i]
    adc eax, [r10 + 4*rcx]  ; Add Shorter[i] + Carry
    mov [r8 + 4*rcx], eax   ; Store in Result[i]

    inc rcx
    jmp .add_both_loop

    ; ========================================================
    ; LOOP 2: Propagate carry through the rest (min to max)
    ; ========================================================
.add_tail_loop:
    cmp ecx, r14d       ; If counter >= max_size
    jge .add_final_carry

    mov eax, [r9 + 4*rcx]   ; Load Longer[i]
    adc eax, 0              ; Add 0 + Carry
    mov [r8 + 4*rcx], eax   ; Store

    inc rcx
    jmp .add_tail_loop

    ; ========================================================
    ; FINAL STEP: Store the last carry bit
    ; ========================================================
.add_final_carry:
    mov dword [r8 + 4*rcx], 0 ; Clear the last block first
    adc dword [r8 + 4*rcx], 0 ; Add final carry (if any)

    mov rax, rdi        ; Return 'this' pointer (required by ABI)

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret


; ========================================================================
; OPERATOR -
; Friend BigInt operator-(const BigInt &a, const BigInt &b)
; Logic: Result = |A - B| (Absolute Difference)
; ========================================================================
_ZmiRK6BigIntS1_:
    ; ABI Inputs:
    ; rdi - Pointer to Result
    ; rsi - Pointer to A
    ; rdx - Pointer to B

    push rbx
    push r12
    push r13
    push r14
    push r15

    ; 1. Compare A and B to find which is larger
    ; We need to ensure we always do (Larger - Smaller).
    call compare_magnitudes ; Returns: 1 if A >= B, 0 if B > A

    test eax, eax
    jz .swap_operands

    ; Case: A >= B
    mov r12, rsi        ; r12 = Larger (A)
    mov r13, rdx        ; r13 = Smaller (B)
    jmp .setup_sizes

.swap_operands:
    ; Case: B > A
    mov r12, rdx        ; r12 = Larger (B)
    mov r13, rsi        ; r13 = Smaller (A)

.setup_sizes:
    mov r14d, [r12]     ; r14d = max_size (Larger.size)
    mov r15d, [r13]     ; r15d = min_size (Smaller.size)

    ; 2. Construct Result Object
    push rdi
    push r12
    push r13
    push r14
    push r15

    ; Call BigInt constructor: BigInt(max_size)
    ; Note: Subtraction never grows, so max_size is sufficient.
    mov esi, r14d
    call _ZN6BigIntC2Ej

    pop r15
    pop r14
    pop r13
    pop r12
    pop rdi

    ; 3. Prepare Pointers
    mov r8, [rdi + 8]   ; Result
    mov r9, [r12 + 8]   ; Larger
    mov r10, [r13 + 8]  ; Smaller

    xor rcx, rcx
    clc                 ; Clear Carry (Borrow) flag

    ; ========================================================
    ; LOOP 1: Subtract shared parts
    ; ========================================================
.sub_both_loop:
    cmp ecx, r15d
    jge .sub_tail_loop

    mov eax, [r9 + 4*rcx]   ; Load Larger[i]
    sbb eax, [r10 + 4*rcx]  ; Subtract Smaller[i] - Borrow
    mov [r8 + 4*rcx], eax   ; Store

    inc rcx
    jmp .sub_both_loop

    ; ========================================================
    ; LOOP 2: Propagate borrow through the tail
    ; ========================================================
.sub_tail_loop:
    cmp ecx, r14d
    jge .finish

    mov eax, [r9 + 4*rcx]   ; Load Larger[i]
    sbb eax, 0              ; Subtract 0 - Borrow
    mov [r8 + 4*rcx], eax   ; Store

    inc rcx
    jmp .sub_tail_loop

.finish:
    mov rax, rdi        ; Return result pointer

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret


; ========================================================================
; HELPER: compare_magnitudes
; Inputs: rsi (A), rdx (B)
; Output: eax = 1 if A >= B, eax = 0 if A < B
; ========================================================================
compare_magnitudes:
    ; 1. Check Sizes
    mov ecx, [rsi]      ; size A
    mov r8d, [rdx]      ; size B

    cmp ecx, r8d
    ja .return_greater  ; A has more digits -> A > B
    jb .return_smaller  ; B has more digits -> A < B

    ; 2. Sizes are equal, compare digit by digit from MSB (End) to LSB (Start)
    ; ecx is currently the size. We use it as the index (size-1 down to 0).
    mov r9, [rsi + 8]   ; data A
    mov r10, [rdx + 8]  ; data B

    dec ecx             ; Convert count to 0-based index

.cmp_loop:
    cmp ecx, 0
    jl .return_equal    ; If we checked all digits and they are same -> A == B (return 1)

    mov eax, [r9 + 4*rcx]
    mov r11d, [r10 + 4*rcx]

    cmp eax, r11d
    ja .return_greater
    jb .return_smaller

    dec ecx
    jmp .cmp_loop

.return_greater:
.return_equal:
    mov eax, 1
    ret

.return_smaller:
    xor eax, eax
    ret