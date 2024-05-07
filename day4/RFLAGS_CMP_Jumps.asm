section .text
global _start

_start:
    mov rax, 0x31
    mov rbx, 0x32

    cmp rax,rbx
    mov rdi, 0x1
    je _they_are_equal
    jmp _exit_program

_they_are_equal:
    mov rdi, 0x0

_exit_program:
    mov rax, 0x3C
    syscall
