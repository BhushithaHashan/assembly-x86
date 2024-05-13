section .data
    msg db "ctrl+c singal caught but u cant stope me !!!",10
    msg_len equ $ - msg

section .text
    global _start
_start:
    ;setting up the struct to hanlder 
    sub rsp, 152
    mov rax, 0
    mov rcx, 19
    mov rdi, rsp
    cld
    rep stosq
    
    
my_handler:
    mov qword [rsp-8] ,0x1337
    mov rax ,1
    mov rdi ,1
    mov rsi ,msg
    mov rdx ,msg_len
    syscall
    mov rax ,15
    syscall