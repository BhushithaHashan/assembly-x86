BITS 64

section .data
_value: dq 67

section .text
global _start

_start:
    mov rax, 1 ;syscall write
    mov rdi, 1 ; fd = stdout
    lea rsi, [_value]
    mov rdx, 8
    syscall

    mov rax,60
    xor rdi, rdi
    syscall



