In NASM (and most assemblers), data definition directives tell it how many bytes to reserve and what value to initialize with:

db = define byte (1 byte = 8 bits).

dw = define word (2 bytes = 16 bits).

dd = define double word (4 bytes = 32 bits).

dq = define quad word (8 bytes = 64 bits).

dt = define ten bytes (80-bit, for x87 floats).