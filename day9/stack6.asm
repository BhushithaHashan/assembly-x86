section .text
    global _start
_start:
    mov rdi, 0xA
    mov rsi, 0xA
    call _add_two_num ;adding ret address of next ins to stack so rsp + 8
    jmp _exit
_exit:
    mov rax,0x3C
    xor rdi,rdi
    syscall
_add_two_num:
    push rbp; moving rsp to align byte address to follow standards and rules even we dont use xmm regs
    mov rbp, rsp
    add rsi, rdi 
    push rsi
    pop rdi 
    pop rbp 
    ret



