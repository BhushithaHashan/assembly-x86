section .data
    my_list dq 5,10,15,20
section .text
    global _start
_start:
    mov rsi, my_list
    xor rax, rax
    mov rcx, 0x4
.iterate:
    add rax, [rsi]
    add rsi, 0x8
    dec rcx
    jnz .iterate
    jmp .exit
.exit:
    mov rdi, rax
    mov rax, 0x3C
    syscall
    