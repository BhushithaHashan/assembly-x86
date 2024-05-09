section .data
section .text
global _start

_start:
    mov rax, 0x5
    cmp rax, 0x5
    ;zf is now 1 5-5

    mov rax, 0x0
    sub rax, 0x5
    ;sf is 1 and zf is overwritten to 0 now 
    js run_if_sf_is_one
    mov rdi, 0x0
    mov rax, 0x3C
    syscall


run_if_sf_is_one:
    jz exit_program 

exit_program:
    mov rdi, -5
    mov rax, 0x3C
    syscall
    