section .text
global _start

_start:
    mov rax, 0xE
    mov rbx, 0xE
    cmp rax,rbx
    je _exit
    jmp _exit2

_exit:
    mov rdi, rax
    mov rax, 0x3C
    syscall

_exit2:
    mov rdi, 0x0
    mov rax, 0x3C
    syscall