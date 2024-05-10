section .text
    global _start
_start:
    mov rax, 0x18
    cmp rax, 0x0
    jl _freezing
    jge _liquid
    jmp _exit

_exit:
    mov rax, 0x3C
    mov rdi, rbx
    syscall
_freezing:
    mov rbx, 0x0
    jmp _exit

_liquid:
    mov rbx,0x1
    jmp _exit
    
