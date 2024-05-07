section .data
    msg1 db "hello "
    len1 equ $ - msg1
    msg2 db "world",0xA
    len2 equ $ - msg2

section .text
global _start

_start:
    mov rax, 0x1
    mov rdi, 0x1
    mov rsi, msg1
    mov rdx, len1
    syscall

    mov rax, 0x1
    mov rax,0x1
    mov rsi, msg2
    mov rdx, len2
    syscall

    mov rax, 0x3C
    mov rdi, 0x0
    syscall