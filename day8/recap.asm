section .data
    msg db "calculation complete",10
    msg_len equ $ - msg

section .bss
    result resq 1

section .text
    global _start

_start:
    mov rax, 5
    imul rax, rax
    mov [result], rax

    mov rax, 0x1
    mov rdi, 0x1
    mov rsi, msg
    mov rdx,msg_len
    syscall

    mov rax, 0x3C
    mov rdi, [result]
    syscall