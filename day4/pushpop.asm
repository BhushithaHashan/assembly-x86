section .text
global _start

_start:
    mov rax, 100
    mov rbx, 200

    push rax ; Stack: [100] <-- RSP
    push rbx ; Stack: [200] <-- RSP

    pop rcx ; Pop the first value to RCX; Stack: [100] <-- RSP
    pop rdx ;  RDX = 100. Stack: [] <-- RSP

    mov rax, 0x3C
    add rdx, rcx
    mov rdi,rdx
    syscall