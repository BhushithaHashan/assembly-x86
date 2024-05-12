section .data
    msg db "age:"
    msg_len equ $ - msg
    invalid_msg db "invalid input!!!"
    invalid_msg_len equ $ - invalid_msg
section .bss
section .text
    global _start:
_start:
    mov rsi, msg
    mov rdx, msg_len
    call _print_msg
    sub rsp, 0x10
    mov rsi, rsp
    mov rdx, 0x10
    call _sys_in
    cmp rax,0xFFFFFFFFFFFFFFFF
    je _start
    push rsi
    push rax
    call _sys_in_validation
    cmp rax,0x0
    mov rdi, rax
    jne .exit
    pop rax
    pop rsi
    call _str_to_int
    mov rdi, rax
.exit:
    mov rax,0x3C
    syscall
_print_msg:
    sub rsp, 0x8
    mov rax,0x1
    mov rdi,0x1
    syscall
    add rsp, 0x8
    ret

_str_to_int:
    sub rsp, 0x8
    mov rdi, 0x0
    mov rcx, 0x0
    xor rdx, rdx
.loop_start:
    imul rdi,0xA
    movzx rdx, byte[rsi+rcx]
    sub rdx, 0x30
    add rdi, rdx
    inc rcx
    dec rax
    cmp rax, 0x0
    je .loop_end
    jmp .loop_start

.loop_end:
    mov rax, rdi
    add rsp, 0x8
    ret
_sys_in_validation:
    sub rsp, 0x8
    mov rcx, 0x0
    cmp rax, rcx
    je .invalid_validation_loop_end
.validation_loop_start:
    cmp byte[rsi+rcx], 0x0
    je .invalid_validation_loop_end
    cmp byte[rsi+rcx], 0x30
    jb .invalid_validation_loop_end
    cmp byte[rsi+rcx], 0x39
    ja .invalid_validation_loop_end
    inc rcx
    cmp rax,rcx
    je .valid_validation_loop_end
    jmp .validation_loop_start
.invalid_validation_loop_end:
    mov rsi, invalid_msg
    mov rdx, invalid_msg_len
    call _print_msg
    mov rax, 1
    add rsp, 0x8
    ret
.valid_validation_loop_end:
    mov rax, 0
    add rsp, 0x8
    ret

    
_sys_in:
    sub rsp, 0x8
    mov rax, 0x0 
    mov rdi, 0x0
    syscall
    dec rax
    mov byte[rsi+rax], 0x0
    add rsp, 0x8
    ret
    