;JA instruction -> 10>5 jmp if above
;Related rflags-> zf,cf where zf set one if result of op is zero and cf if overflow occurs on unsinged ops
; The logic behind why CF behaves differently for subtraction/comparison (CMP/SUB) versus addition (ADD) is one of the most confusing parts of assembly language, even though the internal circuitry performing the math is often the same.

; The difference isn't in the operation itself, but in how the CPU designer defined the flag's meaning for that specific instruction.

; 🛑 The Core Reason: Redefining CF

; The CF (Carry Flag) is reused by the subtraction instructions (CMP and SUB) to signal a borrow instead of a carry-out. This is done to make unsigned comparisons logical and easy for assembly programmers.

; 1. CF in ADD

;     Meaning: Carry-Out.

;     Set (1): If a bit is carried out of the Most Significant Bit (MSB).

;     Programmer's Use: Check for unsigned overflow (the result is too big).

; 2. CF in CMP/SUB

;     Meaning: Borrow.

;     Set (1): If the subtraction (A−B) required a borrow into the MSB position.

;     Programmer's Use: Check if A<B (Unsigned Below).
section .data
    message db "JA success",0xA
    message_len equ $ - message
section .text
    global _start
        _start:
            mov rax, 0xA
            mov rbx, 0x5
            cmp rax, rbx
            ja if_JA_valid
            mov rdi, 0x1

        if_JA_valid:
            mov rax, 0x1
            mov rdi, 0x1
            mov rsi, message
            mov rdx, message_len
            syscall
            mov rdi, 0x0
            jmp exit
        
        exit:
            mov rax, 0x3C
            syscall
            


