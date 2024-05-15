SA_RESTORER equ 0x04000000
section .data
    msg db "ctrl+c singal caught but u cant stope me !!!",10
    msg_len equ $ - msg
section .bss
    counter resb 1
section .text
    global _start
_start:
    ;setting up the sigaction struct to hanlder 
    sub rsp, 152
    mov rax, 0
    mov rcx, 19
    mov rdi, rsp
    cld
    rep stosq
    ;registering sigaction struct
    lea rax,[my_handler]
    mov [rsp],rax
    mov qword [rsp+8],SA_RESTORER
    ;registering restorer function
    lea rax,[restorer]
    mov [rsp+16],rax
    ;calling the syscall to register handler
    mov rax, 13
    mov rdi, 2
    mov rsi,rsp
    mov r10,8
    mov rdx,0
    syscall
    ;clean up the stack 
    add rsp,152


infinite_loop:
    mov rax, 34
    syscall
    jmp infinite_loop
    
my_handler:
    cmp byte [counter],1
    je normal_exit
    inc byte [counter]
    mov rax ,1
    mov rdi ,1
    mov rsi ,msg
    mov rdx ,msg_len
    syscall
    ret
normal_exit:
    mov rax, 60
    mov rdi,0
    syscall


restorer:
    mov rax,15
    syscall
