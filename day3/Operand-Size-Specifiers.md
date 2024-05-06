Purpose: tell the assembler how many bytes to access when using memory in instructions

Used only in instructions, typically in .text section

Specifier	Size	Notes / Usage
byte	    8-bit	    Use for 1-byte memory access (mov al, byte [mem])
word	    16-bit	    Use for 2-byte memory access (mov ax, word [mem])
dword	    32-bit	    Use for 4-byte memory access (mov eax, dword [mem])
qword	    64-bit	    Use for 8-byte memory access (mov rax, qword [mem])
tword	    80-bit	    Used for x87 floating point extended precision (fld tword [mem])
oword	    128-bit	    Used for SSE instructions (movdqa oword [mem], xmm0)
yword	    256-bit	    AVX instructions (vmovaps yword [mem], ymm0)
zword	    512-bit	    AVX-512 instructions (vmovaps zword [mem], zmm0)