;WHAT ARE REGISTERS

;registers are simply places we can store numbers

;eg:8bit 16bit 32 bit and 64 registers
;eg:AL 8bit AH 8bits
;these are stored in cpu permanant
;AX 16bit contains AL and AH registers its essentially oed 


; Think of RAX as a 64-bit Row of Boxes


; RAX (64 bits wide):

; [63][62][61] ... [32][31][30] ... [16][15][14] ... [1][0]


; That’s 64 boxes. Each box = 1 bit.

; ---

; The "zoomed in" names

; RAX → all 64 boxes.
; EAX → the lower 32 boxes (bit 0 → 31).
; AX  → the lower 16 boxes (bit 0 → 15).
; AH  → the upper 8 boxes of AX (bit 8 → 15).
; AL  → the lower 8 boxes of AX (bit 0 → 7).


; ---

; Concrete Example


; mov rax, 0x1234567890ABCDEF


; This puts the hex number `1234567890ABCDEF` into the whole 64-bit box.

; Visual (grouped in bytes):


; RAX = 12 34 56 78 90 AB CD EF


; Now, what do the smaller names see?

; EAX (lower 32 bits) = `90 AB CD EF`
; AX  (lower 16 bits) = `CD EF`
; AH  (upper byte of AX) = `CD`
; AL (lower byte of AX) = `EF`

; ---

; Change Part of It


; mov ax, 0x4321


; This only changes the bottom 16 bits(`AX` part).

; New value:

; RAX = 12 34 56 78 90 AB 43 21


; So:

; RAX= `1234567890AB4321`
; EAX = `90AB4321`
; AX = `4321`
; AH = `43`
; AL  = `21`



;  Key Idea

; All these names (RAX, EAX, AX, AH, AL) are just different views into the same box of bits

; RAX = full box (64).
; EAX = bottom half (32).
; AX = bottom quarter (16).
; AH/AL = top and bottom of that quarter (8 each).



; In the early Intel processors like the 8086, the CPU was 16-bit and the main registers such as AX, BX, CX, and DX were each 16 bits wide. To give programmers more flexibility, Intel allowed these 16-bit registers to be divided into two 8-bit halves. For example, AX could be split into AH, the high 8 bits, and AL, the low 8 bits. At this stage, only 16-bit registers existed; there was no EAX or RAX.

; With the introduction of the 80386 in 1985, processors became 32-bit. Intel extended the existing registers instead of replacing them. AX became the lower 16 bits of a new 32-bit register called EAX, and similarly BX became EBX, CX became ECX, and so on. The split into AH and AL still worked, because AX was still the lower 16 bits of EAX. This preserved compatibility with programs written for earlier 16-bit CPUs.

; Later, with the development of the x86-64 architecture in the early 2000s, the registers were extended again to 64 bits. EAX became the lower 32 bits of a new 64-bit register called RAX. The same backward-compatible structure continued: AX was still the lower 16 bits, and AH and AL still referred to the upper and lower halves of AX. At the same time, new registers R8 through R15 were introduced to expand the available set.

; This evolutionary path explains why RAX did not exist on early 8-bit, 16-bit, or 32-bit computers. It was only introduced with 64-bit processors, but its design preserves a direct lineage: AX in 16-bit mode, extended to EAX in 32-bit mode, and finally extended to RAX in 64-bit mode. This design ensured that software written decades earlier could continue to run on newer processors.



; ->8086 (16-bit, late 1970s): Registers AX, BX, CX, DX, each 16 bits. AX split into AH (high 8 bits) and AL (low 8 bits). No EAX or RAX.

; ->80386 (32-bit, 1985): Registers extended to 32 bits. AX became the lower 16 bits of EAX. AH/AL still worked. Preserved backward compatibility with 16-bit code.

; ->x86-64 (64-bit, early 2000s): Registers extended to 64 bits. EAX became the lower 32 bits of RAX. AX remained the lower 16 bits, AH/AL still functioned. New registers R8–R15 added.

; ->Key idea: RAX didn’t exist on early CPUs, it was introduced in 64-bit mode. Each new generation preserved the lower parts of older registers so old software could still run.

;RAX EAX AX AL AH are used to perform arithmatic operations
;so E is the upper 16 and AX is the lower 16 bits but we cant access the E section as AH and AL,But can access AX.
;mov eax, 0xf4f4ffff here AX = ffff E = f4f4
;but cant access the E section seperately
;in an rax consist of R|EAX and R is upper 32 and EAX is lower 32bit and R cant be accessed alone

;we can do this for lots of other reg too
;AX,CX,DX,BX |eg;CX->CH and CL /DH and DL etc.

General purpose registers
;RAX EAX etc for mathematical operations
;RCX etc are for counting like loops and also bitshifting
;RDX etc are for data I/O cant be used by user programs only for kernal if theres a kernal installed it wont allow it
;RBX etx for pushing and popping eg:stack

stack pointer
RSP is 64 and ESP is 32 and SP is 16 bit and theres no 8bit ones
points to anywhere in mem and we decide as user where to point.

