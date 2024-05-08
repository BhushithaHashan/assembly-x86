section .text
global _start

_start:
    mov rcx, 0x5
loop_start:
    cmp rcx,0x0
    jz loop_exit
    dec rcx
    jmp loop_start
loop_exit:
    mov rdi,rcx
    mov rax,0x3C
    syscall