; boot.asm - Bare-metal bootloader that prints 'A'

org 0x7c00            ; BIOS loads the boot sector here

mov ah, 0x0e          ; BIOS teletype output function
mov al, 'A'           ; character to print
int 0x10              ; call BIOS video interrupt

hang:
    jmp hang          ; loop forever

times 510 - ($ - $$) db 0  ; pad the rest of the sector with zeros
dw 0xAA55                  ; boot signature

