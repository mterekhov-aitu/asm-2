# Assignment 2: Register and Memory Operations Analyzer

## A. Project Overview
This project implements register_analyzer.asm in x86-64 NASM assembly using SASM. It demonstrates general-purpose and special-purpose registers, memory addressing modes, processor flags in RFLAGS, and bitwise operations.

## B. Register Organization
General-purpose registers (RAX, RBX, RCX, RDX) hold data for calculations and can be accessed in smaller parts. Writing to AL (8-bit) or AX (16-bit) changes only those lower bits and keeps the upper bits unchanged. Writing to EAX (32-bit) in x86-64 automatically zeroes out the upper 32 bits of RAX to avoid false data dependencies on previous values and keep execution fast.

Experiment results with RAX:

![experiments with rax](./docs/task1.png)

Special-purpose registers:
RIP holds the address of the next instruction and advances after each executed instruction.
RFLAGS stores status flags updated by arithmetic and logical instructions.
RSP points to the top of the stack.
RBP serves as the base pointer for a stack frame.
CS, DS, SS, and ES are segment registers managed by the OS in 64-bit mode and are not modified manually.

## C. Addressing Modes
Register addressing uses two registers (mov rax, rbx).
Immediate addressing uses a constant as the source (mov rcx, 100 and mov rdx, 0x1234).
Direct memory addressing reads a value by its label (mov rax, [numbers]).
Register indirect addressing loads the array address into RBX via LEA and accesses the value through [rbx].
Based-indexed and displacement addressing use the effective address formula: base + (index * scale) + displacement. Since each dq element in numbers is 8 bytes, the scale is 8. Using [rbx + rcx*8] with rcx = 2 gives 30. Offsets +8, +16, and +32 give 20, 30, and 50.

![addressing modes](./docs/task2.png)

## D. Processor Flags
ZF (Zero Flag) is set to 1 when the result is zero.
CF (Carry Flag) is set to 1 on unsigned carry or borrow.
SF (Sign Flag) mirrors the most significant bit of the result.
OF (Overflow Flag) is set to 1 on signed arithmetic overflow.

Unsigned carry (CF) tracks values going out of range for unsigned numbers, while signed overflow (OF) tracks when a signed operation produces a result that does not fit in the signed range.

![processor flags](./docs/task3-1.png)
![processor flags](./docs/task3-2.png)
![processor flags](./docs/task3-3.png)


## E. Bitwise Operations
With bit_a = 0x3C (00111100) and bit_b = 0x0F (00001111):
AND sets a bit to 1 only if both bits are 1. Result: 0x0C (00001100).
OR sets a bit to 1 if at least one bit is 1. Result: 0x3F (00111111).
XOR sets a bit to 1 if the two bits differ. Result: 0x33 (00110011).
NOT inverts every bit. Result: 0xC3 (11000011). NOT does not modify processor flags because it is designed as a pure bit inversion that leaves arithmetic flags intact for subsequent instructions.

![bitwise operations](./docs/task4.png)

## F. Build and Run
1. Open `src/register_analyzer.asm` in SASM.
2. Set the assembler to NASM and mode to x64 in Settings → Build.
3. Set a breakpoint at the end of `main`.
4. Press F5 to debug the program.
5. Inspect the Registers and Variables windows to verify the results.
