section .text
    global _start

_start:
    mov rax,0xAAAA
    mov rbx,0xBBBB
    push rax
    push rbx
    pop rax
    pop rbx

    mov rax,0x3C
    mov rdi,0x0
    syscall
