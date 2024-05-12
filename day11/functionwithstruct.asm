age equ 0x8
balance equ 0x10
next_user equ 0x18
arr_len equ 0x3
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
    xor rax, rax
    xor rbx, rbx
    xor rsi, rsi 
    xor rcx, rcx
    xor rdi, rdi 
    mov rcx, arr_len
    mov rsi, user_data
    call _get_total_debt
    jmp .exit

.exit:
    mov rdi, rax
    neg rdi
    mov rax, 0x3C
    syscall
_get_total_debt:
.accumilator_loop:
    cmp qword [rsi+age],0x12
    jb .next_element
    add rax,[rsi+balance]
    jmp .next_element
.next_element:
    add rsi,next_user
    dec rcx
    jnz .accumilator_loop
    ret
    
