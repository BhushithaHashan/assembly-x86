section .text
    global _start
_start:
    push 50
    mov rdi, rsp 
    add qword [rdi], 10
    pop rdi
    mov rax, 0x3C
    syscall