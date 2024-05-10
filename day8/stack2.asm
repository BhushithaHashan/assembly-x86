section .text
    global _start

_start:
    mov rax,10
    mov rbx,20
    push rax
    push rbx
    mov rbp, rsp
    mov rax, [rbp]
    add rax, [rbp+8]
    sub rsp, 16

    mov rax,60
    xor rdi, rdi
    syscall