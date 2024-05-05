At the CPU level, an assembly program is just a sequence of instructions in memory. Execution is controlled by:
->RIP or the instruction pointer which points the current instrcution 

->and the CALL /RET/JMP instruction which used to change the RIP
->Conditional jumps
->loops and branches created using labels

program sections------------------------------------------

assembly program is divided into sections

1-> .text contains the actual excecutable code
2-> .data for initailize static data
3-> .bss uninitiaize static data
4-> labels labels are markers in memory for jmp/call instructions 




