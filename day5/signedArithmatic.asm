section .data
    MAX_INT32 equ 0x7fffffff
    ONE equ 0x1

section .text
global _start

_start:
    mov eax, MAX_INT32
    add eax, ONE
    cmp eax,


