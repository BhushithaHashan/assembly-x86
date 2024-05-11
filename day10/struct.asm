section .data
    user_1  dq 1001
            dq 20
            dq -50
    age equ 8
    ammount equ 16
section .text
    global _start
_start:
    mov rsi, user_1
    xor rax, rax
    mov rax, [rsi+age]
    cmp rax, 0x12
    jbe .minor
    jmp .major
.minor:
    mov rbx, 0x0
    jmp .exit
.major:
    xor rax, rax
    mov rax, [rsi+ammount]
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
        