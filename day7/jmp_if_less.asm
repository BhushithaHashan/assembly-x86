;id else using JB ;jump if less than

section .data
section .text
global _start

_start:
    mov rax, 0xA
    mov rbx, 0x5
    cmp rbx,rax
    jb jmp_if_rbx_less
    mov rdi, 0x1
    jmp exit
jmp_if_rbx_less:
    mov rdi, 0
    jmp exit

exit:
    mov rax,0x3C
    syscall