section .data
section .text
global _start

_start:
    mov al,0xFF
    add al,0x1
    jc cf_flag_true
    mov rdi,0x0
    mov rax,0x3C
    syscall

cf_flag_true:
    add al,0x3c
    movzx rdi,al
    mov rax,0x3C
    syscall
