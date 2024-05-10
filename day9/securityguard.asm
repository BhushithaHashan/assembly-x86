section .text
    global _start
_start:
    mov rax, 0x32
    cmp rax, 0x64
    jb _staff
    jmp _guest

_exit:
    mov rax,0x3C
    mov rdi,rbx
    syscall

_staff:
    mov rbx,0x1
    jmp _exit
_guest:
    mov rbx,0x2
    jmp _exit