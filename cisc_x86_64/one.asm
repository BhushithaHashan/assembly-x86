SA_RESTORER equ 0x04000000
section .data
    msg db "ctrl+c singal caught with replaced sigaction !!!",10
    msg_len equ $ - msg
    msg_replace db "sigaction for cntrl+c is set back to terminate from now on",10
    msg_replace_len equ $ - msg_replace
    password db "secret",0
    password_len $ - password
    msg_prompt db "Enter password to terminate: ",10
    msg_prompt_len equ $ - msg_prompt
    msg_fail db "Wrong password. Program continues.",10
    msg_fail_len equ $ - msg_fail
section .bss
    counter resb 1
    old_sigaction resb 152
    password_buff resb 16
    log_struct resb 32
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
    mov rdx,old_sigaction
    syscall
    ;clean up the stack 
    add rsp,152


infinite_loop:
    mov rax, 34
    syscall
    jmp infinite_loop
    
my_handler:
    cmp byte [counter],1
    ;je normal_exit
    je replace_sigaction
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
replace_sigaction:
    mov rax,13
    mov rdi,2
    mov rsi,old_sigaction
    mov r10,8
    mov rdx,0
    syscall
    mov rax,1
    mov rdi,1
    mov rsi,msg_replace
    mov rdx,msg_replace_len
    syscall
    ;jmp normal_exit
    ret
restorer:
    mov rax,15
    syscall
