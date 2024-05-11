section .text
    global _start
_start:
    mov rax, 0xFFFFFFFFFFFFFFCE
    cmp rax, 0
    jl .loss
    je .even
    mov rbx, 0x2
    jmp .exit

    
.exit:
    mov rax, 0x3C
    mov rdi, rbx
    syscall
.loss:
    mov rbx, 0x0
    jmp .exit
.even:
    mov rbx, 0x1
    jmp .exit