set pagination off
set disassembly-flavor intel
set confirm off
file hello64
break _start
break stop
define hook-stop
    echo \n[current instruction:]\n
    x/i $rip
    echo \n[registers:]\n
    info registers rax rbx rcx rdx rsi rdi
end
run
layout asm
layout regs
focus asm
