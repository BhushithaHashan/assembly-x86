section .data
    msg_to_print db "hello world",10
    msg_len equ $ - msg_to_print

section .text
    global _start
_start:
    mov rsi, msg_to_print
    mov rdx, msg_len
    call _print_to_stdout
.exit:
    mov rax, 0x3C
    mov rdi, 0
    syscall

_print_to_stdout:
    sub rsp, 0x8
    mov rax, 0x1
    mov rdi, 0x1
    syscall
    add rsp,0x8
    ret
    