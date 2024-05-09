;int i = 0; while (i < 5) { i = i + B; }

section .text
global _start
_start:
    mov rax, 0x0
    mov rbx, 0x1
    mov rcx, 5
    mov rdi, 0x1

loop_start:
    cmp rax,rcx
    jb loop_body
    mov rdi, 0x0
    jmp exit

loop_body:
    add rax, rbx
    jmp loop_start


exit:
    mov rax,0x3C
    syscall