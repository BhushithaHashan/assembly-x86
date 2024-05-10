section .text
    global _start
_start:
    push 50
    mov rax, rsp
    push rax
    pop rbx
    mov rcx, [rbx]
    mov rax,0x3C
    xor rdi, rdi 
    syscall
    