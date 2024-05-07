section .text
global _start

_start:
    mov rax, 0xA
    mov rbx, 0x5
    mov r8, 0xC
    add rax, rbx
    sub rax, r8

    ;exit(60)
    mov rax, 0x3C
    mov rdi, 0
    syscall
    
