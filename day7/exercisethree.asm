;Logic Goal (Signed): Implement the logic: if (A > B) { RDI = 0; } else { RDI = 1; }A (RAX)	+127 (Max positive 8-bit)
;B (RBX)	−1

section .text
global _start
_start:
    mov rax, 0x7F
    mov rbx, 0xFF
    cmp rax,rbx
    jg if_greater
    mov rdi,1
    jmp exit

if_greater:
    mov rdi, 0
    jmp exit

exit:
    mov rax,0x3C
    syscall