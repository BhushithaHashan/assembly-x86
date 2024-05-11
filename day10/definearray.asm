section .data
    my_list dq 10,20,30,40

section .text
    global _start
_start:
    mov rsi, my_list
    mov rax, [rsi]
    add rax, [rsi+0x8]
    jmp .exit
    
.exit:
    mov rdi, rax
    mov rax, 0x3C
    syscall
