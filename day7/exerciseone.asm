;if (A > 10 AND A < 20) { RDI = 0; } else { RDI = 1; }

section .text
global _start
_start:
    mov rax, 15
    mov rdi, 0
    cmp rax, 10
    jb failed_exit
    cmp rax,20
    ja failed_exit
    jmp exit

failed_exit:
    mov rdi,1
    jmp exit
exit:
    mov rax,0x3C
    syscall