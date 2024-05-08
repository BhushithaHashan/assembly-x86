section .text
global _start

_start:
    mov rcx, 0x1
    mov rdx, 0x5
    

loop_start:
    cmp rcx,rdx
    jg loop_exit
    inc rcx
    jmp loop_start

loop_exit:
    mov rdi, rcx
    mov rax, 0x3C
    syscall