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

