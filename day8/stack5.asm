section .text
    global _start
_start:
    push 0x32
    mov rax, rsp
    add byte [rax], 0x1E
    push qword [rax]
    pop rdi 
    mov rax, 0x3C
    syscall

