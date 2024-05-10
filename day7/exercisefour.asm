; if (A > 100) { RDI = 10; }

; else if (A < 0) { RDI = 20; }

; else { RDI = 30; }

section .text
global _start

_start:
    mov rax,0x32
    cmp rax,0x64
    ja if_A_greater_100
    cmp rax,0x0
    jl if_A_is_negetive
    mov rdi, 0x1E
    jmp exit

if_A_is_negetive:
    mov rdi, 0x14
    jmp exit

if_A_greater_100:
    mov rdi, 0xA
    jmp exit

exit:
    mov rax,0x3C
    syscall

    