section .data
    message db "OF flag 1",0xA
    message_len equ $ - message
    message_two db "OF flag 0",0xA
    message_two_len equ $ - message_two

section .text
global _start

_start:
    mov al,0x7F
    add al,0x01
    jo if_overflow

    mov rax, 0x1
    mov rdi, 0x1
    mov rsi, message_two
    mov rdx, message_two_len
    syscall
    jmp exit

if_overflow:
    mov rax, 0x1
    mov rdi, 0x1
    mov rsi, message
    mov rdx, message_len
    syscall
    jmp exit


exit:
    mov rdi ,0x0
    mov rax ,0x3C
    syscall   