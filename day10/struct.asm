section .data
    user_1  dq 1001
            dq 20
            dq -50
    
section .text
    global _start
_start:
    mov rsi, user_1
    xor rax, rax
    mov rax, [rsi+8]
    cmp rax, 0x12
    jbe .minor
    jmp .major
.minor:
    mov rbx, 0x0
    jmp .exit
.major:
    xor rax, rax
    mov rax, [rsi+16]
    cmp rax, 0x0
    jl .debt
    mov rbx, 0x0
    jmp .exit

.debt:
    mov rbx, 0x1
    jmp .exit

.exit:
    mov rdi, rbx
    mov rax, 0x3C
    syscall
        