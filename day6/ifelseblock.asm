section .data 
    message_one db "message_one",0xA
    message_two db "message_two",0xA
    value equ 0x5

section .text
    global _start
        _start:
            mov rax, message_one
            mov rbx, message_two
            cmp rbx, rax
            JA if_ja_success
            mov rdi, 0x1
            jmp exit

        if_ja_success:
            mov rdi, 0
            jmp exit
        exit:
            mov rax, 0x3C
            syscall