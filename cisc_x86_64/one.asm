section .data
    msg db "ctrl+c singal caught but u cant stope me !!!",10
    msg len equ $ - msg
    
section .text
    global _start
_start:
    
