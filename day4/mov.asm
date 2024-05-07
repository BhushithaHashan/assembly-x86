section .text
global _start

_start:
    mov rax, 0x1122334455667788
    mov rbx, 0xAABBCCDD
    mov rcx, rax
    mov rdx, rbx

    ; exit(0)
    mov rax, 60        ; syscall number for exit
    mov rdi, 0         ; exit code
    syscall
