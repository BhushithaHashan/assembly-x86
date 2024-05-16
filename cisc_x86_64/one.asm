SA_RESTORER equ 0x04000000
section .data
    msg db "ctrl+c singal caught with replaced sigaction !!!",10
    msg_len equ $ - msg
    msg_replace db "sigaction for cntrl+c is set back to terminate from now on",10
    msg_replace_len equ $ - msg_replace
    password db "secret",0
    password_len equ $ - password
    msg_prompt db 10,"Enter password to terminate:"
    msg_prompt_len equ $ - msg_prompt
    msg_fail db "Wrong password. Program continues.",10
    msg_fail_len equ $ - msg_fail
    new_line db 10
    new_line_len equ $ - new_line

section .bss
    counter resb 1
    old_sigaction resb 152
    password_buff resb 16
    log_struct resb 32
    char_count resb 1
    user_in_len resb 1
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
    mov byte[char_count] ,0
    xor rax,rax
    mov rax,1
    mov rdi,1
    mov rsi,msg_prompt
    mov rdx,msg_prompt_len
    syscall
    xor rax,rax
    mov rax,1
    mov rdi,1
    mov rsi,new_line
    mov rdx,new_line_len
    syscall
;changing default terminal settings

;taking user in
    xor rax,rax
    mov rax,0
    mov rdi,0
    mov rsi,password_buff
    mov rdx,16
    syscall
;user_in_len store
    mov byte[user_in_len],al
;check the char count
    mov rdi,password_len
    cmp rax,rdi
    jne wrong_pass_log
;restore default terminal settings 
    mov rcx,password_len
    dec rcx
password_check_loop:
    movzx rdx, byte[char_count]
    cmp rdx,rcx
    jb comp_char
    je normal_exit

comp_char:
    movzx rax,byte [password_buff+rdx]
    movzx rdi,byte [password+rdx]
    inc rdx
    inc byte[char_count]
    cmp rax,rdi
    jne wrong_pass_log
    je password_check_loop
    ;cmp byte [counter],3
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
wrong_pass_log:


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
