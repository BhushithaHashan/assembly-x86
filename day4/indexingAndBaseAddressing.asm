section .data
    array_numbers dd 0x2,0x3C,0x41
    array_length equ $-array_numbers

section .text
global _start

_start:
    mov rbx, array_numbers
    mov rcx, 0x0
    mov eax, dword [rbx + rcx*4]
    mov rdi, rax
    mov rax, 0x3C
    syscall

