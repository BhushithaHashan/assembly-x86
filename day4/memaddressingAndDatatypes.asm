section .data
    val_1 dd 0x32
    val_2 dq 0x4444444444444444

section .text
global _start

_start:
    mov eax, dword [val_1]
    mov rbx, qword [val_2]
    add rbx, rax
    jmp _exit

_exit:
    mov rax, 0x3C
    mov rdi,0
    syscall
    