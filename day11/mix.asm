
balance equ 0x8

section .data
    ALIGN 16
    message db "richest person:"
    message_len equ $ - message
    ALIGN 16 
    users   dq 101, 500
            dq 102, 1200   ; This is our VIP
            dq 103, 750
    user_count equ 0x3
    user_stride equ 0x10
section .text
    global _start
_start:
    mov rsi, users
    mov r12, [rsi]
    mov rcx, user_count - 0x1 
    mov rbx, [rsi+balance]
.loop_start:
    cmp rbx, [rsi+user_stride+balance]
    jl .new_highest_user
    add rsi,user_stride
    dec rcx
    jnz .loop_start
.loop_end:
    push r12
    sub rsp, 0x8
    xor rsi, rsi
    xor rdx, rdx
    mov rsi, message
    mov rdx, message_len
    call _print_str
    add rsp,0x8
    xor rax, rax
    pop rax
    sub rsp, 0x10
    mov rcx, 0xF
    xor rdx, rdx
    xor r8, r8
    mov rbx, 0xA
.int_to_char:
    xor rdx, rdx
    div rbx
    add dl, '0'
    mov [rsp+rcx],dl
    dec rcx
    inc r8
    cmp rax, 0x0
    ja .int_to_char
    inc rcx
    add rcx, rsp
    mov rsi, rcx
    mov rdx, r8
    call _print_int
    add rsp, 0x10
    jmp .exit

.new_highest_user:
    mov rbx, [rsi+user_stride+balance]
    mov r12, [rsi+user_stride]
    add rsi, user_stride
    dec rcx
    jnz .loop_start
    jmp .loop_end
.exit:
    mov rax,0x3c
    xor rdi, rdi
    syscall

_print_int:
    sub rsp,0x8
    mov rax, 0x1
    mov rdi, 0x1
    syscall
    add rsp,0x8
    ret

_print_str:
    sub rsp,0x8
    mov rax, 0x1
    mov rdi, 0x1
    syscall
    add rsp, 0x8
    ret




        
