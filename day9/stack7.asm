section .text
    global _start
_start:
    mov rax, 0x19
    cmp rax, 0x12
    jb _reject
    cmp rax, 0x1E
    ja _reject
    mov rdi, 0x0
    jmp _exit

_reject:
    mov rdi, 0x1
    jmp _exit
_exit:
    mov rax, 0x3C
    syscall
