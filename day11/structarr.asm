age equ 8
balance equ 16
next_user equ 24
section .data
    ; User 1: ID 1, Age 20, Balance -50
    ; User 2: ID 2, Age 15, Balance -100 (Ignore him, he's a minor!)
    ; User 3: ID 3, Age 30, Balance -20
    user_data   dq 0x1,0x14,0xFFFFFFFFFFFFFFCE
                dq 0x2,0xF, 0xFFFFFFFFFFFFFF9C
                dq 0x3,0x1E,0xFFFFFFFFFFFFFFEC

section .text
    global _start
_start:
    xor rsi, rsi 
    mov rsi, user_data
    xor rax, rax
    xor rdx, rdx
    xor rcx, rcx
    mov rcx, 0x3

.iterate:
    mov rax, [rsi+age]
    cmp rax, 18
    jbe .element_mov
    add rdx, [rsi+balance]
    jmp .element_mov
.element_mov:
    add rsi, next_user
    dec rcx 
    jnz .iterate
    jmp .exit
.exit:
    xor rdi, rdi
    mov rdi, rdx
    mov rax, 0x3C
    syscall





